Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B13606A68F
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=EwK5Uwv4;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hBpjAGot
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5FE00602FA;
	Wed,  2 Dec 2026 11:40:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5FE00602FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208049;
	bh=4WGoYdw70sotKRpfByguhujArcPkupUVa1xXDx3ytRA=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=EwK5Uwv4rZNcKAS88D1el/efy7Rsu6nDr5Plx488ahZi4Y6RM38b2WETaZz6x0Mzo
	 LzxR29Gwg1Q2Rb2l9sPuBoXeYEyBG1ORydLDga5esFMaeeoDyj54abFErSDJAqG/4p
	 w293JqOTcnbgtlcr1DTrfVQpfQsZn/OH3Gms+mRc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 67A89F8077B; Wed,  2 Dec 2026 11:34:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4FA4FF897F3;
	Wed,  2 Dec 2026 11:34:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 98A9AF8026A; Mon, 30 Nov 2026 10:03:12 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.19
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796029388;
	b=ccEGMfBWUU8AbpfND6oOjHyZgO6qmcWaoW8cYFPD6DN6mElGV4m2GHBU3atyJLJtbNII
	 CiU4RblwZ4fbNOoBAItaLF2T2U48+uYSs+DCFEku+Kyy5dy+SWP1ChmKBGLXaCKF577GD
	 AnaOcSrVMO/qZeA4SrNeaenGqLpbp/J2NXCoO+xfVz6RXoUNtVAKgddyXIc7iUs4InZbI
	 6Yphe5U/99cV3L5h5Y1fBwgsK7AX+6rr6q9AVR4ARqdH1fQGYvW2TvUNSulMmNSg/g5h5
	 NPfhjK8pnvrGpC3i1E43hMiQLh7bTgoLUhs05MsnRhEx5iMPMpLEH79qDnMOwXL7ZXw==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796029388;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4WGoYdw70sotKRpfByguhujArcPkupUVa1xXDx3ytRA=;
	b=VebYRlunJ3gibb66Ib3IG4GrgSUPrMKp/K38VEeh4jONqSiwhwjBRTD+8Yl+ljz1vrj/
	 M81ADK9pv/4b3JfONclwS98djTfwr6pX5DgIpiTwZcCd1n5SBg3rH2PyCUb37l2m3MNoj
	 fIL9K5ARJVSkC4HNOTBbL1LLjYVNi6rqxsePhd2K0CaRK8aRpElqzThJwGLnyi+2L23z/
	 6iZmhJvhkqhjT163c0bJmYR/Kqq988hrTNHfdXgwy1o5HsJKi4IJNlYRVFJoZizZ3rZgk
	 SbBRWCnr2AENspuxCBUZmxdieNiECc+TXexWuojVCXrrNtgkJgGynszgLThvTc80hZQ==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=hBpjAGot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.19
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011019.outbound.protection.outlook.com
 [40.93.194.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 108F8F8025F;
	Mon, 30 Nov 2026 10:03:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 108F8F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=hBpjAGot
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c/dxkfhBX3a+TNCEBmrXvDl8Tyul62xAz8f8ayRDXSN1bfmzpwNix6sVsCSPf0NCAgL+3IxHSP2bX6A+lFC+i8fUtlZMddbd0audPKa0iM0scCTpq8I6OC2/pTUYR1pNa/Z7SZp0kpJobUZxdAz4de4Jjb3bhVZe7q6bbTIUo4VHdKqfFTm7ugHjtc5J/mT2QMGESsLILUXsVfVU2z/OqlASn74cmnPYDoXVwdHF6OQY3xD2likv1VOO7bqGkDUDnrIa8nBDp+DvVqaeuy8VQ6/Z2srOeZhlhPPYFMoFPwt7oOQsI9EfR7DX/IJgu4xcomSYEMsxdO9+wTpXRKu3Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V7b9l7ohRREiQXlfBg779jmGWB8YskTEqRU5SSct9gE=;
 b=C1xIJbX+B3BRv408xhTYvyQyGrtpNATI/2Y6ial7eQs7BrBeY8XDy85i9rcpDx0kSPZ5OdLtjU4X7k93g/zAoqVIHYDZ4brpEGT8xFHrRye62V2DfdC6kSR1/7a/8oHkCYgYph/IV00DN3hiqezYF4n7fkKjPaOCVG25x4UXF/FL/ps36W5lIGCcyo5LewqP18GJXijJQAk/3Hgvfv5ZZJaYDo8SYvwl19Sl9S6jQ5aU7/FvU/RoH+LzYXJgCmgMtT4YkJnrEv7KVGNbKViKKS5K8TqUv7kr7h8hdj4Ct07Xm2nfrcRvLKVYgOvkYnm2yNFV1ygnxRn9/14yYxPCQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V7b9l7ohRREiQXlfBg779jmGWB8YskTEqRU5SSct9gE=;
 b=hBpjAGotNFLeRbApL9SGtY/DyMrig3Zwe2EXNL2cJkR52dIB1HWqSU25Jq9vOFB1laQU7bi1b4k7ua/RLc1HMoue8Zmvg8MoLLq42uUCGMm+TnLRULrwpdugN4lWt7GwvtMpEer+HDCRoENskjn0F1Y6NxEd5YC4APLyvA5dTLc=
Received: from CH0PR03CA0106.namprd03.prod.outlook.com (2603:10b6:610:cd::21)
 by MW4PR12MB6778.namprd12.prod.outlook.com (2603:10b6:303:1e8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:02:58 +0000
Received: from BN5PEPF0004698A.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::a8) by CH0PR03CA0106.outlook.office365.com
 (2603:10b6:610:cd::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 09:02:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN5PEPF0004698A.mail.protection.outlook.com (10.167.245.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 09:02:57 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 03:02:55 -0600
Received: from sof-build.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 03:02:51 -0600
From: <sravisar@amd.com>
To: <broonie@kernel.org>
CC: <alsa-devel@alsa-project.org>, <lgirdwood@gmail.com>, <perex@perex.cz>,
	<tiwai@suse.com>, <yung-chuan.liao@linux.intel.com>,
	<Basavaraj.Hiregoudar@amd.com>, <Sunil-kumar.Dommati@amd.com>,
	<venkataprasad.potturu@amd.com>, <Syed.SabaKareem@amd.com>,
	<Mario.Limonciello@amd.com>, <Richard.Gong@amd.com>,
	<Vijendar.Mukunda@amd.com>, <linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <sound-open-firmware@alsa-project.org>, "Siva
 Subramanian Ravi Saravanan" <sravisar@amd.com>
Subject: [PATCH v2 1/2] ASoC: SOF: amd: acp7x: enable ACPI target power states
Date: Mon, 30 Nov 2026 14:32:22 +0530
Message-ID: <20261130090246.3653208-2-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130090246.3653208-1-sravisar@amd.com>
References: <20261130090246.3653208-1-sravisar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698A:EE_|MW4PR12MB6778:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ca8b1bb-1529-4f2d-3ef2-08df4ec0ba58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 
	uv4JoISGLK/AxXu6MrTee8iuL2Wneos0drYIyvGV+sAsBJmjZ7S7Hp9SUvKgXESfOCMe8VAUwu/jB6l3OsMbeldeXqgkAAkgBZrbmtSwOvHm77w6IfuMA3JZhQnXjRBy3EJVrEzCMnUj99xrkpLBT3Jdk8jwPsI0B5x4bmAfNs382DfKRqmRlRZG3SRNIh07Bw6i1Vl2DvakwGvGb/n/N/EUn52o7tcjM4IuPssMrKXL4XbHH3Z9BIwTaWYMp/qp2hwkL+v3/6m9DZQtycSfsay+7UB9Pbi//oVSQUX/rO2WVgBbJRuzLkXtBqeOb4hioKH8WdVxr9bJ94fY/NzU8KYDPMgMigeuyR9UCRF9ZZBXwpS5hh9E/KtWvGB/8+2UNyR903/F4QRgahibIvDUd8vep2Dz/2w4/NafddhmSVog66aSncFERxH3xf+kBIpp9LUq0bG5Prp4EZ6f/rhA7YW8yPFG6Hc7l/JFiq2Oz3pw8qCE7rXbmXWqHBoeFWTcPfW18DDUWsyb+7J+orARfGTiz4iHuA0RTay/cQNKsn6QYZhxs5m3t/NCRFGhM2mZS9Ea8zwLbLvnWZkVSka/69Vto6RtNnlZ/DYPIsnQtU9GfrPZUYFoIa3P42SVJJfV79+HxrKYgAzl9UiE1vNfeXYue40LkNoqhCjwBMxxbCu+hAObLPDUCjc2GtAFwbKO84ccbBb5SNtcatBiRDMHqA==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	otooefz35mqkRC6mglRhEwatKUE2qKiZKtXZEnViQuWPzOiWl5qdMOzEL7o1SXWjWBkxZct5aY37nNnoF7fg6gL8RRVTMy5O3U6oqs72AjRCC+Om1pr5WbS1x+NAmGEwRXwdO3i7+3k3ChhJlcmDKz1EXkKDhf1p3OzQIrO2rSmlM9eecNSsLr0TbZMhvQUjUKzfV+672MIFEzl2kLzuAuSTzDknhKiXwv6SVu5mb2Aq1wf5wpVxJjJ4bYvg+qVdrEmE+B3tRS/vC+IDOhGkj2E8G/xct9RlsZSVoZJG4aE+JQ/yWwc/rVFCFNS1ODX1DS52IClxRo/BoeF0pydNCCbppZJeZuOuDVYaSOuo05OX9t8ejdXZqiToISQC6i4IG0q7V66yi3+l1NIYhyAQBN3//q0drSaPRpxHVKfGIGN7PS78VXl2a7xqzzpe60G8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:02:57.6545
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 4ca8b1bb-1529-4f2d-3ef2-08df4ec0ba58
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	BN5PEPF0004698A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6778
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DBQYB3Q4HDIR4JRGCLIVBZWTXGUOKMYZ
X-Message-ID-Hash: DBQYB3Q4HDIR4JRGCLIVBZWTXGUOKMYZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:56 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DBQYB3Q4HDIR4JRGCLIVBZWTXGUOKMYZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

The ACP7.x PM handlers need to distinguish S4 from S3, since the ASP
firmware carveout in DDR is lost across S4 but preserved across S3.

snd_sof_prepare() derives sdev->system_suspend_target from
acpi_target_system_state() only when use_acpi_target_states is set;
otherwise it defaults to SOF_SUSPEND_S3, and S4 is never detected.

Set use_acpi_target_states for ACP7.B and ACP7.F.

Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/sof/amd/pci-acp7x.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/sof/amd/pci-acp7x.c b/sound/soc/sof/amd/pci-acp7x.c
index 6aa16d1a12b95..e6edefff5ab9d 100644
--- a/sound/soc/sof/amd/pci-acp7x.c
+++ b/sound/soc/sof/amd/pci-acp7x.c
@@ -67,6 +67,7 @@ static const struct sof_dev_desc acp7b_desc = {
 	.nocodec_tplg_filename	= "sof-acp.tplg",
 	.ops			= &sof_acp7x_ops,
 	.ops_init		= sof_acp7x_ops_init,
+	.use_acpi_target_states = true,
 };
 
 static const struct sof_amd_acp_desc acp7f_chip_info = {
@@ -110,6 +111,7 @@ static const struct sof_dev_desc acp7f_desc = {
 	.nocodec_tplg_filename	= "sof-acp.tplg",
 	.ops			= &sof_acp7x_ops,
 	.ops_init		= sof_acp7x_ops_init,
+	.use_acpi_target_states = true,
 };
 
 static const struct pci_device_id acp7b_pci_id = {
-- 
2.43.0

