Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE89606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=jEJv3lgD;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KegPLZGi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5DA32602AA;
	Wed,  2 Dec 2026 11:32:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5DA32602AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207536;
	bh=SDajPh09ofwfMKmNCkAI76RyUjsqHK+1jaLv3VQt0pg=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=jEJv3lgDerz4rPBP6Rl57e2KsJBaw2SDeisgJkpkO7bmmzjCZaOBP/N1LRHCY7BGQ
	 ilOdO+SGCo1cMTrFTMC0mey9Hu2GI6Xxqgq15s5SVfTXz+2IKYu5ebS8/+NGAe5VIy
	 riP9uN1i/RsN9cTFk/5ZFG9uRS3xD5ONkR5g3Rgw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DEE58F8068F; Wed,  2 Dec 2026 11:30:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DE44BF80680;
	Wed,  2 Dec 2026 11:30:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 06FE8F8057F; Wed, 25 Nov 2026 06:39:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.21
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1795585147;
	b=RjvB40U8hNWolvYLhAIB9IuR8FFr2bCQsQMu2Y/9X50T+RsGNID9nFtMN93kDHroRy6s
	 5xiXCm4mUEePL6X5pfwgah5JchnEZQUWDEPimtv4zZA2bzeaJ3QitPU71H2V4QCwmud58
	 72DsBqK8pYr3dPTeHRehRXTAhZXMQ2Nt0PjQX99RgzOt8y961BIwniFn8J3PvKB0i6wHF
	 +wFVmmTw0WeAszNiASrW5mmjsnPtQcDy7Dazbb8YRUMcHNfJW+PBXfg2oU9Qq5kmRPlhP
	 MNY7k6GHyAQ03NbbO6eVtam83J/iUMvFM1s0Z//ALAMkj3UHtlulhYN4Jfd6Uy3x75A==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795585147;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=SDajPh09ofwfMKmNCkAI76RyUjsqHK+1jaLv3VQt0pg=;
	b=gcGmBb0Sitk0VlNcy4IkqzNRxqCNxsVR5hPCj5CPDXzFlsxABZVPQDwtPTKAJoeMsWoP
	 PtyduDxH/4I6ganKe6E7pjsAMzr2TJ3ieeglkhGooc022KZsJjciaEpDjoe6wOLCJoOft
	 mTuhVI2KR21Pq/YIgAlOWKcsBHzJ8zWsbKNXmYQPL6l+DmB6TvRDljjE1xOfwRpQUZ9te
	 n+aVKqeOm+vkhLZ5hOlTcyrCYeI8yYw+55ZvbVvtyy5UajLHY0wc4iAve8L360C55mFpW
	 IRa33AKEm/l8SYEkzF2iaB1pE/H6YQcsxCn7ZRLdJzQIS7rF0bttXLFRtEH/zsvx+qg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=KegPLZGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.21
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011021.outbound.protection.outlook.com [52.101.52.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 78159F8012B;
	Wed, 25 Nov 2026 06:39:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 78159F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=KegPLZGi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nFIr0o8Lhk8ynHh5VcbLIRCyvqOI8+GKjFaL+Lqv71Ou0vAOIJ1/zCHTrfJ2biiSaTQuUU8QLukMt6h8J76bHcnUnUBjvmqJf81covxB6PDTLQf5a0NsY16h5Ep8PEfvkb8h1dfQljtNunh1tH5FD/GgAXyIA4m7hB9YjWpzEK2OcBMxd5obM2yHk+qw2Nx0rJhAfrrrERZHU5O2jXRaGqT7IneZrJ+RYmCxjmu0/kv0lGC3bMduNX/DQ1rnxkICedT3qJiRJXQChdBQByZg0t/YEBD1wzEq6txgrjVdt6h2CtbyXlwXJ/d+Z5PA0YpJ5FLpB4lXTO/syVz0lXu8lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VfN/enoVL0p87JF+Em3y/WvwpYjY4zAPrPMM1mpZa3A=;
 b=LivCYjcpF9cxfp3MF/GyKhH8aRVJ8mqfXxRIy1/sPkHKmJZY4LXFiz3xiCei9CFKcQtdtX3+bs499epxKhTlbpX6Q0lnyVyye/ZNLsvg1mEHWHBsNrlI6/gyCC2JaUGInD6SLNULrtw/s5YO6OGMhTxqbVXxHb11zu78QReRHUMpMJ9MOje51idBchOr0yVGP6yjq45ADhMmHp7eN9LtSTW3QPU6tFqml0ZtPqhuwf3HDyYNoHBj631y1NTGz/IEa6ilo9VSHOpOiCJR2a095aDq1qa55YfDtl8JNyVcoGV6c1XVWkD42/clVoBjyImEG/rg2MhpHRji+aGkKIPxdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VfN/enoVL0p87JF+Em3y/WvwpYjY4zAPrPMM1mpZa3A=;
 b=KegPLZGilPIZeIcT7Ppm45kwrJIsr2cyDTTunQGL2T8ZO21MP3hFjCAVAMbho905YddB4betUkqRy0SVjieAG86jVmXgJ+6DowtcKEjDOQoi7oZzxCOaLIta5Zt4zvCvDrSFCTedEPT49rPekNBSojC+SliaJrInGADOjPUp/vY=
Received: from PH2PEPF0000385F.namprd17.prod.outlook.com (2603:10b6:518:1::6d)
 by PH7PR12MB7259.namprd12.prod.outlook.com (2603:10b6:510:207::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Wed, 25 Nov
 2026 05:38:54 +0000
Received: from PH7PEPF0000000C.namprd04.prod.outlook.com
 (2a01:111:f403:c95d::5) by PH2PEPF0000385F.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.7 via Frontend Transport; Wed, 25
 Nov 2026 05:38:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH7PEPF0000000C.mail.protection.outlook.com (10.167.243.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 25 Nov 2026 05:38:54 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 24 Nov
 2026 23:38:53 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 24 Nov
 2026 23:38:53 -0600
Received: from sof-build.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 24 Nov 2026 23:38:49 -0600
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
Subject: [PATCH 1/2] ASoC: SOF: amd: acp7x: enable ACPI target power states
Date: Wed, 25 Nov 2026 11:08:04 +0530
Message-ID: <20261125053843.1611378-2-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125053843.1611378-1-sravisar@amd.com>
References: <20261125053843.1611378-1-sravisar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000C:EE_|PH7PR12MB7259:EE_
X-MS-Office365-Filtering-Correlation-Id: 6be18051-8b5c-4997-b979-08df4ab664af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|261009223027099003|22082099003|18002099003|261021121427099003|261102123227099003|56012099006|10067099003|11063799006;
X-Microsoft-Antispam-Message-Info: 
	7f/ky2OZYbyKVxJlBXgJTyUeF034eo3iGXhlkjfpJQy/UQZTU0fncLOoo/dpjafxZyq70Kg2UShuK9jAmkIM6QmLV2vZRVS/y3MUJbOSlcFkY3rKFn70kwerYnBYYZvW6vAoDr83Vtd2TKCRNEczBDMmrrDSlCQnfAQXdJ3PM/fbrPxZl0upiInsqgtvOlBityGaXWit14FeI0SZ7LLdHns5E+LPGi1Lu/GPrvGvQy6BD5pWi7NRFVkijhXVRzPQ7wybRT0V3hYJMFiervAjH1EMS9tnCK6NMU1tSTSswgqtBreN4HdS+PU6a8VNPvwEG231FtdK96sHTQO/OjI2+lnZ/zG4iJQXENGm41nmmsvbEGl8oIc1QUcXpsVi+UPISEShQeGKZbOVfoBy/kTUOJtB/OhzzBcr6aUi0QPpQCxB6vnQlrJDEqUxas1iufynC2oTyXGXFtG+lHh5KjyMTJwvR+y529d4rMQSi85oCEbdETn8wQZi9Hn+8+5kaQtvWJR6EnoKZRtGrIB5YJke4pCsSn+PwVqx/trXZvfr8rmtdqRV2Yv/sy7ITq4JLmWogknF58eKcJAB7E8VxUT45eRP2uAEFkVWezw4SxS+98NGDflEv1MFspyaNADZIG2xnET+RJAxjfH99uh5tc18R8zbgvKcjUKf7KrZRZOPlc1F7Wr6mfC8n7ZTk0b9X4qKQ6WRsm2g4mv9mm2BgXvRgw==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(56012099006)(10067099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	Wf7MxDTLliFFeDvja9iKR89hxcaJTLTfZLg6lvH5eSDpbs537EEZSSUkvH3HhWIoHuzdz0ivnsdATWh+s8zSu+EoKHx3Ttzi6w1jJxADNXaE4oZ7lAmNdjYcoXQWw9aIYqlnGswOwh1/+FlnKLMdpVkKWrv1Z8uPzeR0K8XEk3D8ftMYk9JW0DAV8kYhW7CNKm1H5SiO9GSbaAd4EC4XJidXhKiPT29C77UeaGS6g8D8IhltFeUGCOFI3caB6Iswp8vWThlVZBgiUj7SlZYTk+Q3GgeJPtjt+x+/WjuDlZqmbuM/egYvD1JINPGk6sMb8Ovp4/STv6CXPFDKGcG2tE8hA38int6RzeNurfwjPABC2ztv7ytxZbzPt+F10ZkrdZ6MbSTNHuOxRjPtE3hbag4MrNdz39iuoBPvaPXGu9xkG+4PeOEflu8ytGIRIbq+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Nov 2026 05:38:54.2513
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 6be18051-8b5c-4997-b979-08df4ab664af
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	PH7PEPF0000000C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7259
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ITUKORMD2SD3EW4TRB4YD2FVUGZIBPIT
X-Message-ID-Hash: ITUKORMD2SD3EW4TRB4YD2FVUGZIBPIT
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:41 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ITUKORMD2SD3EW4TRB4YD2FVUGZIBPIT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

The ACP7.x suspend and resume handlers need to tell S4 (hibernate)
apart from S3, because the ASP firmware carveout in DDR loses its
contents across S4 but not across S3. They rely on
sdev->system_suspend_target for this, but snd_sof_prepare() only
derives it from acpi_target_system_state() when the device descriptor
sets use_acpi_target_states. Otherwise system_suspend_target stays at
its SOF_SUSPEND_S3 default and the S4 path is never taken.

Set use_acpi_target_states in the ACP7.B and ACP7.F descriptors so that
system_suspend_target reflects the actual target state (S0ix, S3, S4 or
S5).

Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/sof/amd/pci-acp7x.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/sof/amd/pci-acp7x.c b/sound/soc/sof/amd/pci-acp7x.c
index 5a21ab8ebb4b9..b27798f2007bc 100644
--- a/sound/soc/sof/amd/pci-acp7x.c
+++ b/sound/soc/sof/amd/pci-acp7x.c
@@ -66,6 +66,7 @@ static const struct sof_dev_desc acp7b_desc = {
 	.nocodec_tplg_filename	= "sof-acp.tplg",
 	.ops			= &sof_acp7x_ops,
 	.ops_init		= sof_acp7x_ops_init,
+	.use_acpi_target_states = true,
 };
 
 static const struct sof_amd_acp_desc acp7f_chip_info = {
@@ -108,6 +109,7 @@ static const struct sof_dev_desc acp7f_desc = {
 	.nocodec_tplg_filename	= "sof-acp.tplg",
 	.ops			= &sof_acp7x_ops,
 	.ops_init		= sof_acp7x_ops_init,
+	.use_acpi_target_states = true,
 };
 
 static const struct pci_device_id acp7b_pci_id = {
-- 
2.43.0

