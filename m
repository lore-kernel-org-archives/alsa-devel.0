Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A24D606E123
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HbOt5N+Q;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FaAZhHLC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 51778609C4;
	Mon, 21 Dec 2026 19:07:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 51778609C4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876489;
	bh=9gqpcaw/noMZZbxfuVCbdMu1IK5ya+4zUjdXw1he+XU=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=HbOt5N+QydWsjl9UJYZV7uzzScZe+r3BkNH60SVw9IkI+prC5iFrcBAVMLL1Ox6xp
	 19Jd/cqf2nRlEe0G/br8ub2YZoYNF5hbEjfO3w+3bvtEWmgwJtCeqIYsKoiOQ2Xx8i
	 A+iqGx5h0XxurYkwK1ThM8x1NFl2pOfotAsE4afo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B1D3BF89762; Mon, 21 Dec 2026 18:52:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 74701F89763;
	Mon, 21 Dec 2026 18:52:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 65B0BF805C2; Fri, 18 Dec 2026 09:39:32 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.13
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797583171;
	b=HZb/9WBQhV3kANE31wHU5qqkKGD+Cd7IKeVVf7svRhKa8cyROX+mmDcLCaHInxhdR6eX
	 Fx9yOsiQkw2Qgnko0C/tt/55+wD4lrNbylBoHaZagq73XgSHAhRrYiUb/0HJVSzMItI+9
	 oSoqVaYJGCT2NckwNM8BKMem8jGaO5NnUovG7NjPR9+K5/MXmYYeu7r9G00pQ59qgtpvk
	 iUONy3LgZB3MGuKnA3JaWAKXx4vD7ess8QMUxwPNO2tI/pejqHqdFcGrBdevwvBpnAaEW
	 3acjWs5ZcA5+h7d9NGJ+nKxgepjgrM1rWZarILv2fnodK4GKPbuBAWxfalTB1OnSbXw==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797583171;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9gqpcaw/noMZZbxfuVCbdMu1IK5ya+4zUjdXw1he+XU=;
	b=RK0SpQfLYfWda8mh6MXDwtYZMycg3vyyHQ80ujuA8zxXsvG3vYtpPfHQvBoGTgMvhi9B
	 BZ1itw/hRImof+C6F33xcnO3JPJ+CuTBYxjEkZgYh9qafQNL9DzN59DxZc+B5mUazdUPw
	 uBgPY+q64m7Wu3KBMKrhS4wRYCbmYyPyj/ZH/o+fHUct6HvIezWnGz9Bb6botQmrmO0qU
	 anOPIPJWTTryBSe4h53ESyhU4MmEKy5r7OGMchvnzR+stodMQFxSaRi+Xf+t/WjKrqB42
	 Vi81sCJTiJOXhgjA4uyU9wSDtvUP3HX08md/vslyISi9O4NJJu5Fjopm4/d8uXH4zrw==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=FaAZhHLC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.13
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 9C806F80073;
	Fri, 18 Dec 2026 09:39:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9C806F80073
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=FaAZhHLC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cyFpezA7L1oGoNHhHFgkt/kEZCAubmG/c0YWCrxDfSQE4qVaGI8QLdURntgW/uDw2VMdhDsO5YVFsM7wRjDMQ5iX+q7u76yb5oJSU9oiTD5xhOT/6Evefk9bB2y8kAtBZ88nV6LDp2ZosMbyy1IJK8tfm2qZs1E2Ag1W9k6YFUggiiAF5/G2W8VCvQQBwsiYB3svxH7yTBrAej9AFmF0X4vOeurVdlYcL/ASoB7qny2ycLa7D21QxLGFqqN9zPqoCEvktVAn9R+jOIste08etSmNhVdEeei3RqeKkhFR9qzhEcAVLi/k+pXfS9IvH/JaBzSJizOKhgfYerQmSq+8/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qgjvc1z2WM0O1idnDWbZKdmgLiJB+UMC7G+4ty3bzSc=;
 b=lW9PRtV/HidhagVRrUTpez6e/x8xzgEBrzgOJMnqcuiTxsmErb+gCiphsv1Ef7Jvv/4jctNlGvKNxnMB6QIYiBHTaVKPpL+YZZzViuDqtigLaH+NEpQzOfPpq4Lv7N68GfvvpcODCOMkxf4J5OM8APuDbtSvEonuq2/tkB/kEJ8EQ/7cGXQ8GpfAHvVMPX4QJvyoAJtyeL4hQG+mOPB1RFckVS+q/R0Bw7uA1qmckdXOFuIONxZ2bpxihRD+DR0j8WNcxcFpcRfUXh3HUffwrudqR5tO3C5tG3lMyedzmrCsdkL2R9aNZaG0oITqkxbPVQ0NCdjioJ4n4oWfNK7aMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qgjvc1z2WM0O1idnDWbZKdmgLiJB+UMC7G+4ty3bzSc=;
 b=FaAZhHLCKBt6qlOEEF5Dpp33cSKt1D9zdFuzvslVMSGrvO3NLWhLnCOdfu13/94/dgenY77pJzvaiIn8Bx7UBzWkmeFtl00BL8LFD84GV+CUK2s/cIVuuhx9CKgWAVtgNVYkQHu/7X9dDTbtpb5ykyNxSiKzwG27xxZW5SwySSM=
Received: from BN0PR04CA0117.namprd04.prod.outlook.com (2603:10b6:408:ec::32)
 by BY5PR12MB4257.namprd12.prod.outlook.com (2603:10b6:a03:20f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:39:23 +0000
Received: from BN7PEPF00000094.namprd03.prod.outlook.com
 (2603:10b6:408:ec:cafe::3e) by BN0PR04CA0117.outlook.office365.com
 (2603:10b6:408:ec::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 08:39:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000094.mail.protection.outlook.com (10.167.245.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 08:39:23 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 02:39:22 -0600
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 02:39:18 -0600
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
Subject: [PATCH v2 2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF
 SoundWire machine
Date: Fri, 18 Dec 2026 14:08:53 +0530
Message-ID: <20261218083903.776845-3-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083903.776845-1-sravisar@amd.com>
References: <20261218083903.776845-1-sravisar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000094:EE_|BY5PR12MB4257:EE_
X-MS-Office365-Filtering-Correlation-Id: 84a883ab-b749-4947-8aea-08df5ce26ad3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|376014|1800799024|11063799006|56012099006|6133799003|261009223027099003|18002099003|22082099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 
	Yjmczs+m5ZPTrR4QX1qAQsVgUGgzSQDF3yBzBXryAHIaFISgM/m52RAZF3mJoN/nifAAtRo1JfwWVERu3ixxceUjn2Ybv0LpSnf20qpbtpwt82Gl1qX/3lHnZGqIhnrhSS+XePMuoPqwPwaVxUgUWKwNDiCJKng+GuQgWHTQ6tNDbXl1lDLmf/licfBY51ZsVURA4omC1YiS1pVgQHzwZwgE3IdPa6UXqdfL00qxQKxeFANUHhLSpL4mxNSe4ggBe/boI9Lw0S0e0IT3nz+qi7ytng9NUDY76ush7jyks3X4ltSBg5RTp6b5qzhvm55gtjacY406+6WFxPHq5VYG3/VmsXC/m1ZQ4vZzR9SMbBZVrOCE0OujEXUbVS9JQ7X2VmVkzNnLZBYHiVylSh7LJpbdXtFPiHD7DoR1Vcfmw9Nyaw+akzf5ga157szWf1F6lQe+7ycG+bQkYSceKAGj7YkTk9x/EG6z+OupD8k9WLd1HmpB3FZ5fxyRhpmmPp84ikKrTUoRK3GOUeCaSCDj0zo2amK8gxqzNXYSZisUYjq36YCwSDSm3PfRZtXiIcYHtpfSdW4/IcciP2UHXKx0CNg+87QCtNuJAM6xfGyA8wiqsxFQH9jhUT3JeXovxWr0eDzDZQexejJWVMncE0qiBN4DD+wzTOTlDC/vbRm36CpXI2ZkT/Dua+7Nlcrx4ESdyURiEYXUZ02/2M5fKp6EOQ==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	0emHouVttWoRoIbwvN3EUeurix31wYsTx/F4gF+MB4UB3dnUxHVgM/9A2v2/OjvopP1z3Edr0VQIP0XOuSGULZ5813wLsSiBNKm9X0KQqbriiimW5HK5WsdT1jMclMzjTZt4O/Nanu2hzLgkd1CKJATvdvBJom/6Cou0aJMDS2wVRK1PSS3r7h5DW43VDNhof19TMKDbGO1vi231Tyd3JrYh7vgYub1dB2UZH36ZZLTGpwkoDByiAAz3SxsotqKjuJ0dhr3fyhBwiZeNi+oGTX5+mBlclSRhiEQB0ddRVUQJEcMBDuNZiF7xnXTJZahuK5bAE6HnSUIXgg+wsMLf8keBHnKLeEDXx+cs6oGlE9bgOae00ZaRsVzjCeAuHqup2RKbim05wurDn0ZMm9qCi7T0Su10aojFqHKHgHln6tYmlC6diVs1FBiIqUSLIxHV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:39:23.4072
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 84a883ab-b749-4947-8aea-08df5ce26ad3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	BN7PEPF00000094.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4257
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ECH7RV6CEK477X5QQD3W5526RMH2E6YE
X-Message-ID-Hash: ECH7RV6CEK477X5QQD3W5526RMH2E6YE
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ECH7RV6CEK477X5QQD3W5526RMH2E6YE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

The SOF SoundWire machine driver supports platforms with an RT721 SDCA
codec, but the codec driver is not selected and has to be enabled
separately in the kernel configuration.

Select the RT721 SDCA codec driver so that it is always built along
with the SOF SoundWire machine driver, as is done for the other
codecs it supports.

Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/amd/acp/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
index 08577dfaae9f2..a3bff14026826 100644
--- a/sound/soc/amd/acp/Kconfig
+++ b/sound/soc/amd/acp/Kconfig
@@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
 	select SND_SOC_RT715_SDW
 	select SND_SOC_RT715_SDCA_SDW
 	select SND_SOC_RT722_SDCA_SDW
+	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA
 	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
 	help
 	  This option enables SOF sound card support for SoundWire enabled
-- 
2.43.0

