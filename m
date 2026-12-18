Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AA3606E127
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Pdy6zfkP;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PjdmX5hh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 80BB5609A3;
	Mon, 21 Dec 2026 19:08:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 80BB5609A3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876500;
	bh=VM6h5kd2YZ4RG0g65cvGOURu8GmLZSte6ftWXEO1+oM=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Pdy6zfkPUcD/2MIeqhYrL9zCDD75+UVJh6AB3kF3hVYBmB8x7BSGQBR1/OTKKyA2M
	 8s5jKt+uT7AmmCJdFitDZ/o4z5iCUAjKonPofeafVnyQbNrwdPKUHkl8Ptk4YjmJKX
	 OIBHUZSNY/uCLe1ja9A+m0euZTVi5A1LqSkuip3s=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 59496F89776; Mon, 21 Dec 2026 18:52:45 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2881AF897A3;
	Mon, 21 Dec 2026 18:52:45 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 59902F80538; Fri, 18 Dec 2026 09:39:55 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.0
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797583194;
	b=hdV3i4zMjGUQ7Nm3qUT+yze341BxzjqPVb21WJ9/zjA5b2UhqsAdwwxTA2SRPdOT6Qs9
	 0KsBZG6/4wCZEIdtkioO96stQRDEk6PwcPrXdVZ1McQsBBHEohL93V13/ZFB+TcieliGZ
	 RxTM+9Vo97C4LR/+7BMvwxd5N/8+msGqQgxUvblNlNMSld2m6mDgA+itn9OmyRcxRholJ
	 nJaZpORFIELG0XpGsu+8jup4//sEz+KHhLuJ0GSUQiZ514eJax3BDb8kfHPlhl79Hmptb
	 oGcaHHhkgP1f0or4Z1inKApT76YFCCIubb/BLEsmvqzJ3OhSQrPu10m2XyOr+ZcE8Ig==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797583194;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=VM6h5kd2YZ4RG0g65cvGOURu8GmLZSte6ftWXEO1+oM=;
	b=ZNapABIh+wgX1Je+gzA+ahNVev2eyWD7Vl9pzBqxHsDhM6vWgAwvtqj5Tm9EamViK8wr
	 CG4BCpiKm9g/vkjiKQEkgJBdxf/Sld31pt2hPF0GhPBglF7JkQ6l70DeUXZJtvh4d3HjR
	 jjCOFvmGDyuiZpIa2KaeOdbRCQ6D77Kq6Cx4cmyplN7lSm2NoDdzvjpp9dBejXgbtFW52
	 ht3IRFc8OdlVrfrkuLKSviPDY/Ul1itX2yjBUHjJ1Eyz1JIZqQcA3WL6e0SyJWQ5J3bEJ
	 BfJDLSazbv4APwaxL4a92s7XD8j4Ynd8rKLEr/lTU3xqIihGCl700IwS0ZQ9tG3Q2Gg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=PjdmX5hh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.0
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6369BF80073;
	Fri, 18 Dec 2026 09:39:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6369BF80073
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=PjdmX5hh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tufi5VzCWq4Yyj1QkJ9ocbiAzl1iUO13RYg9TTz85coRBxE3A/6Jild8NNYKyoufC0mjfLMhNbJilPJQE3uHc9oNhwrgcCznuL9ow3KESMlT8DUORi81WQO7DHRcumiI5E3SRJdq/qsg272fvxrFOsCA/hpMljqIx6c/YaZPp1ip0o5gqk9mm3jufcbWu4Iq8XnyC/rTHkrFFUZkgFCnFx3h1ipKH+8K1nE8yY9IaIW+wpRCFtDxMA7m7p9wzQ9UJog5fnhFFYsZBAc2+NrZfEqqCfhBp79QL2U9fqxeuCs2Jv52C+6WBfffAmG1Z7FxkPaz69eUdz0ipTfJw5ztRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5CsB2mJf+4PzNpuArJIuhIhGempi2WlXTbD3wWdE8fA=;
 b=enCPng8PiFLGQc+K68N2mC7zRzmAO40oedChK6CRkzesvokGDWjWfrHAcQTO1f2ObLKwWAe4ZG520j4uUqD1ajBXlQg3FVb80gZw0GvOB+dLRX5+FOBNi9a5tSXoJc+fA8GQ0IVTCJafSR+dm7cfSvPOKpcODsXTgS224neC5rRY9KzWzKbp0Fb3lULUoyAyIeEIRkFdcqCn2FVPFSVdywaCiL+j2lSVZsm+ipncpE1yl+dPPHmLy1cWphpYmYgl9T7UkgwbRpLVcstcDnOhztEpKurA5OdsDyrNj5Vr5bMkd98CN9umErq2Q8Sibfgr1ZSW82aMd+rKzJezh6glUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5CsB2mJf+4PzNpuArJIuhIhGempi2WlXTbD3wWdE8fA=;
 b=PjdmX5hhjCpRCEiriqGpOMvkN25WIs6EHoRBDn+IWsPbPaaMsfhtEAa0iVM/+8cjkF4cdfsSUbbDDhWjvXdyaDdCFM+rEYQuSat5a3N1tGa6Yyhv6XogOpcF74ELY0ppXS8mv85x6JKpu1XhbyUyMIehiSjNYL1Hgn7lVmZzbbk=
Received: from SJ0PR03CA0004.namprd03.prod.outlook.com (2603:10b6:a03:33a::9)
 by MW4PR12MB6802.namprd12.prod.outlook.com (2603:10b6:303:20f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 08:39:45 +0000
Received: from MW1PEPF00018890.namprd03.prod.outlook.com
 (2603:10b6:a03:33a:cafe::ad) by SJ0PR03CA0004.outlook.office365.com
 (2603:10b6:a03:33a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 08:39:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW1PEPF00018890.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 08:39:44 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 02:39:18 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 00:39:18 -0800
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 02:39:14 -0600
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
Subject: [PATCH v2 1/2] ASoC: amd: acp63: add RT721 SoundWire machine
Date: Fri, 18 Dec 2026 14:08:52 +0530
Message-ID: <20261218083903.776845-2-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083903.776845-1-sravisar@amd.com>
References: <20261218083903.776845-1-sravisar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018890:EE_|MW4PR12MB6802:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c84092d-9e1b-4891-0bad-08df5ce27783
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|22082099003|18002099003|261022105027099003|10067099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|56012099006|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 
	PsYujs6F5G0ZKvRQnnuR8v25FzCQx1pN1SKbWDK9QN6YeyB83v3z88BmpG+EPk3mMy+IkAD+GmiaEKRl7XhExscUZKH74AGpvGAE+A7K2l+UuASTqgcn3mcfkHY7XdVhJ/ZzSQqYxtBJS9iTT8Q0KfhEQlwWvbb1gUcXgaIu9Tq6muknKq1AETqpOSpBdEzJxXSoFs2wyX8NzJd4S4YF3AN4N8Y0smFgHfD89B7dthg44Wc+JAgWxeATTDEpaUZdSpNboSY/2b5Zyr8z7fx+KyN1hVyiRj/lUTJtqgq561LnVAMyO2jzY83LjFw3SGLueJ6JOexiZtArmDhObRyLx4zTBmvVj/Kdaj1jbdSrZczakEgyTSAvSpGrJDl6Lb2qmicX5YypV6NGD7WYDdxX0HqBD35oNgLX2LIiNBTjgBkWfvMRqYmor7vbOIMTl6d6dHit91DCNlN7z5y09uo57HDCSn5fJfSzrr5krjR+4ttHFXG/u8Vu8opR9kF4lp+V+hrH3Len3TUQ3m7yVgl6qRtQBGCSTDYFb8O0eJPA19WtuQEllltC4Y/p2a0PrP7D6SVLSxMDQM9Myk08WvDvSm2eF6aDOVtSdtXHQ/krz30MZ1G727WaFgNfe4U3ViD5i31q7uNvoO0MAhHQ200jHIST7d+oAW01VL+SJQ4LnJQTfu8YugrD+erS6R7Ncq2qe6X0HKatynfUgn6sLfr7EA==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(261022105027099003)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	yp5WbbeeNRn59MMGbRCoClsX2LmXyYtQXGyfLotfanlbVZms0wAc/i+qMxixrA3+RDWBtUMeW1nJ/YXWF81G7BjKUa2aPK1LezaEs7BpJWDBD3txE7Yfb0qPYvLORZxIy/+nfhj+pfXfGc9pBcZKcN7K/QC3o6hC9tdDHnGEiZl8j7I6BM+RlSMgniwmYiY4uq7ADSiKtjOyA992dpCABwJ/6NYlQo0dDZmzx33rzhYtMgmgbmZDCNG81T89YY2LxTsNw2KRmW09ZTYV/uIFlsIMD9bSu6BVcn/iDKCS5PGDdhyVpfMmlkL0Tb6QUmeTUC2kbqwSyR7CcapFkKfZjTjDDqoEtDs4XTr5cybayreUbpDIVczZl98+pftXO807raEF/hTRjvdQEfiEpiJe+0ttO/FCjXA3hU6CUQUOxmRmYWk4VdMVEkQENrKWnfC7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:39:44.5987
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 6c84092d-9e1b-4891-0bad-08df5ce27783
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	MW1PEPF00018890.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6802
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: JOQ76WRO34WPDGDWGPGFY6G644EXRAUJ
X-Message-ID-Hash: JOQ76WRO34WPDGDWGPGFY6G644EXRAUJ
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JOQ76WRO34WPDGDWGPGFY6G644EXRAUJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

Add a machine entry for ACP6.3 platforms that have a single RT721 SDCA
codec on SoundWire link 0.

RT721 exposes three endpoints: jack playback/capture, the internal
speaker amplifier and DMIC capture.

Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/amd/acp/Kconfig                |  1 +
 sound/soc/amd/acp/amd-acp63-acpi-match.c | 44 ++++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
index 23ce610eabce3..08577dfaae9f2 100644
--- a/sound/soc/amd/acp/Kconfig
+++ b/sound/soc/amd/acp/Kconfig
@@ -182,6 +182,7 @@ config SND_SOC_AMD_LEGACY_SDW_MACH
 	select SND_SOC_RT715_SDW
 	select SND_SOC_RT715_SDCA_SDW
 	select SND_SOC_RT722_SDCA_SDW
+	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA
 	select SND_SOC_ES9356 if SND_SOC_SDCA
 	select SND_SOC_TAS2783_SDW if SND_SOC_SDCA && EFI
 	help
diff --git a/sound/soc/amd/acp/amd-acp63-acpi-match.c b/sound/soc/amd/acp/amd-acp63-acpi-match.c
index 4f448c711c2cb..5dd257fbe54d3 100644
--- a/sound/soc/amd/acp/amd-acp63-acpi-match.c
+++ b/sound/soc/amd/acp/amd-acp63-acpi-match.c
@@ -510,6 +510,45 @@ static const struct snd_soc_acpi_link_adr acp63_es9356_only[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_endpoint rt721_endpoints[] = {
+	{ /* Jack Playback/Capture Endpoint (AIF1) */
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{ /* Speaker Amplifier Endpoint (AIF2, internal amp) */
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{ /* DMIC Capture Endpoint (AIF3) */
+		.num = 2,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+static const struct snd_soc_acpi_adr_device rt721_0_single_adr[] = {
+	{
+		.adr = 0x000030025D072101ull,
+		.num_endpoints = ARRAY_SIZE(rt721_endpoints),
+		.endpoints = rt721_endpoints,
+		.name_prefix = "rt721"
+	}
+};
+
+static const struct snd_soc_acpi_link_adr acp63_rt721_only[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt721_0_single_adr),
+		.adr_d = rt721_0_single_adr,
+	},
+	{}
+};
+
 struct snd_soc_acpi_mach snd_soc_acpi_amd_acp63_sof_sdw_machines[] = {
 	{
 		.link_mask = BIT(0) | BIT(1),
@@ -533,6 +572,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp63_sdw_machines[] = {
 		.links = acp63_rt722_only,
 		.drv_name = "amd_sdw",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = acp63_rt721_only,
+		.drv_name = "amd_sdw",
+	},
 	{
 		.link_mask = BIT(0) | BIT(1),
 		.links = acp63_4_in_1_sdca,
-- 
2.43.0

