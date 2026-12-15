Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6662606A321
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DPi7xDer;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x97nMTmH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 493ED60244;
	Wed, 16 Dec 2026 18:04:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 493ED60244
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440700;
	bh=Jt+9d+pwsu1sFGr9iezm+MFEwb8FnW4XdhktexTuvMo=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=DPi7xDerowAH2iTksjse44EVGZKVHIuk8Yo/C/tj593mbCax3Nva5JNrnCnbGy0I8
	 M5/DJF7H22Unxk9GXsdETu8cLqzzrhVJyTFUUcW2yCcozHZX8hurU7Nu4krsAABDf2
	 9isG+3p4vhDZt7aFrbCOhplWGa435jxI2aP5GCtc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7F176F8074B; Wed, 16 Dec 2026 18:02:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4FE27F89614;
	Wed, 16 Dec 2026 18:02:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 825C4F80568; Tue, 15 Dec 2026 08:07:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.20
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797318421;
	b=ecR2M71bwQxUKW7AjpLbNdO70eHsYOK/L2Q6h8r4KbV0ZF5Xzn2M8Cbgwu0lIjLnixBf
	 eimel9jnCWKF6VFuxleWwlOn3V4B2y2GEuT8ssVcVlCA39wfJDVoVa5uWALvV+0tvrtFX
	 8x64aPjUyw7mv35jxDDIaVAc6YWdqPH/sxVDX71MhJIAAqwPK7F+TFvFmFmeRgbpFvAU0
	 DS/B8d5EGf1+0K9VIVyZQkd3zhMuu9LEoIo/ZGTEw0Ax1wgTc8zzQrgAR9N1OSxyomKSJ
	 3/mUj87bYA0ly3GyCqcnuffE4Ode11B5s87ULfpTKp49pv1//JBH0XYSGcRy4hJ0Sng==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797318421;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Jt+9d+pwsu1sFGr9iezm+MFEwb8FnW4XdhktexTuvMo=;
	b=f3NHxXAwDbSlM6if9bhBHCEOLjxfEWs0mWYVjqesEG89uCvALiscCBiMFprN8V3XmVN5
	 vLiZ1xCD+392IfH+nWhuuzvfbBeZcA+yE26y3CxaOn95uQQyW45RUy8vW3deiKxIPS+hm
	 NqYRX7p5B1gl66v78HQtSWRJcaoIfsrN4DPF7+UHRcCTw4sHQZzK1fV13TrVO+1jYh/dS
	 vfTvkERXv9KzlprCo9Y8Rn0tYxv/FAekzUhh6pw/cKAd3Jv0XXzDnqpitY+48Mvx7LTH7
	 tbKdRrULToXn0EQiWmQaKbClVHafWPrAJgkCgL8p7PpQDAS58UgGWds+G10zXign5/A==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=x97nMTmH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.20
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011020.outbound.protection.outlook.com [40.107.208.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 60F63F8001F;
	Tue, 15 Dec 2026 08:06:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 60F63F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=x97nMTmH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oqnD50QSEDISiVOxln2kkfjTMdLoMbOFRPzvivTCyOwGdB41dw9IjAwGYLUZpb9K2mV3YNNEEBrLSbm4hJIM3PyCJjw/TKFfXQ/SUbUNvE/YnL2Aqmxn1IwuJDoOseUixCBLlFFRDM333WwlWp9HJOj6zRfxN8Sn0cOsHkkOZex9Ep6YCeXkpIn+7Ngc/QDNippKgfOe0UzjYrdiPs9sFF89d9uz0yQ4ZHIrc+9V2FuvNV+v4yPP8e1XINavCrCCoPa+6SCN2ngXpgBj3Kh2ay94g5mszhIDPyyljMcn+ZsXmtaFkYxPtk2wDOQXt9mkIflPzANXpYQZYiw+eoLGlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t7B4sPfN7U48IZ4iST0Q7BbdURNJhQCJ7MSSmTfmJqs=;
 b=ovOTDbEXaBxnO/vqHsxbtjj+Wh8J2+YuHGfI9kQ8OSKqYwnTxLc9yxh7+GSrILIuSOsnTcJZ0nLmG2OsrKHwdjgl7QZB4ELX7YD8UX/zM+Wefvq/IHuAVBEZY0/rQUlfl4dNqoOcQAemlYdXkhuvDqiyilXnJlqRE43UtetsrWbDU/W6eZSSdN45+pRmI3Pi5uQSkza567Fy2Q5ZxhNdFrWSwl2rC7tSssKBeUGFuecDrgGyJFy3vrjlZlpU6BotDp849+4GSmRqomW6REgMNB0RZqvC1ir7RgjKNEWTgeKFPrPJZ6SxgeYxhYmfXoJdyFakQkZYz7ClzlPPAisoAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t7B4sPfN7U48IZ4iST0Q7BbdURNJhQCJ7MSSmTfmJqs=;
 b=x97nMTmH2n/IE7QH4Qi39D9Ut7vsJe42WyBwYZEgvTXaxfWAmyAJK7wMDMPA2K1mAvjz8NWVO9v3HWLXqythx+TaWWhtXgCfZdFG2dvXL/tVDMf2SFHfgmWataMV9fL2CjMgKdiKyjXxYzQNky4yA5Yl9uu/6RkQ0VWFxixYv7s=
Received: from SJ0PR13CA0204.namprd13.prod.outlook.com (2603:10b6:a03:2c3::29)
 by PH7PR12MB6660.namprd12.prod.outlook.com (2603:10b6:510:212::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 07:06:50 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:2c3:cafe::ae) by SJ0PR13CA0204.outlook.office365.com
 (2603:10b6:a03:2c3::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 07:06:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 07:06:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 01:06:49 -0600
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 01:06:45 -0600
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
Subject: [PATCH] ASoC: amd: acp63: add RT721 SoundWire machine
Date: Tue, 15 Dec 2026 12:36:34 +0530
Message-ID: <20261215070644.2292841-1-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|PH7PR12MB6660:EE_
X-MS-Office365-Filtering-Correlation-Id: f47990e3-c0e9-4788-1803-08df5a79fd73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|11063799006|6133799003|261022105027099003|261021121427099003|261026140227099003|18002099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 
	47JPb7YE6lho4aTAPw8n0vXbflZYbdifFh7gb7tmi5LJD479uEfkhljas3UF8qAkkytNVgI9Wg3gGi0QbYYkcy+9gIDpYtPv0UzVEpKDxmACRwvLatvYZAoxjuB3OY00pjRLX4VFiXNiE4//tfxLAb5zGp6SZqHXMEmx9m/jG+XSfIYnFnoqocNhXZWqF7vVJa8nZ7MmFtQ1m34R5uqVkaK1RHGhN+cqqIyXBC9g08Q5KWXMk48d65kEvd201PE/stt7Jd7eq0gnM6LoWqOEECKcozGbLjXGmiYTI3a4QQrKtPS1/1URT3JuBjHOASnw+BWrg7Q8qzcoCSLK6Snn/8LI/Li+kBRlo0gBO6aQasSeksXVQnrImKvMviJ2Qwp3WOvzv3GJqY0+wDcGiJEt8ACkOo7oCobdcpc/+o8HwqyB84rFQFQoW1ujMAtrdIH+MxucXLny/JVJ/t/FKVzPRmwN0el1hnGZGRYBpFBaWdu8kY39dyaCQ9yeGaYkPWir2OlC+VbZKjP0SrGAWotUdfLMyiCISi+ntrY+wd++ZZ9Dv2JAdtMSW/WTw1ibSdoPmmnnLwNi0XyLYPb69dptDvjjTGKDeHuOGrYhZcFx35A7J2bwVz/38CjkW1+iNxQa/FoaEVKyJ0+LIgng9kyPf48eJK9dUIcHtc3Hjcicqc7N+2yo/QcEmcvm9TdgMcU6fq3oQM2Br/f6DMHGDzsavg==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261026140227099003)(18002099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	twEwL83Rp2e+idSaomW/4M1ZLxaoFJHXkRDxCYUXAYE6PgC7SA+QFDEFgcPUvuw8rM105GuxHjkFXYfTu4qYZQlhXfgv4u7c/nt/QggkEq5L/z+MHrExz8CWCJhFi2yxUIeZ9i+/LnVjPKyMTY93o/pu4erhkuhjskOPw53bn81C2YGQ3kAZ2nwGr+Jcq6LEuihYofcviQTxq411nww/C5pQ0jAySbvljeolmOwUcgvN9eefyJ0mf8tqd2nqqeE4Qpex0FNMSxK4QbaSgzfuu05ItRDB0bvwrglpbysfXZ1KrD3O0NAye94m7pAuomBf4RQMixrb2yuOGBgN9ku8WLJlEL4UD/9zY0TNJwKCcC8jsARgb2YXoeB/4n8qNw60R0ac8FS/buHIOlIwDeV05jxcgYxksRE9FEBn1J2arQQW5ILvak6k9oAuh/TMqdXl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:06:49.8339
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 f47990e3-c0e9-4788-1803-08df5a79fd73
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6660
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZDYPASPSIQ2TCDLAQ3HIFCBTEVQVM2A4
X-Message-ID-Hash: ZDYPASPSIQ2TCDLAQ3HIFCBTEVQVM2A4
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:15 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZDYPASPSIQ2TCDLAQ3HIFCBTEVQVM2A4/>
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

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/amd/acp/amd-acp63-acpi-match.c | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/sound/soc/amd/acp/amd-acp63-acpi-match.c b/sound/soc/amd/acp/amd-acp63-acpi-match.c
index 4f448c711c2c..5dd257fbe54d 100644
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

