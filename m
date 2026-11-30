Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59B5606A691
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NxzFIlt+;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gjt2y8tF
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 39897603F1;
	Wed,  2 Dec 2026 11:42:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 39897603F1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208134;
	bh=4C5WQ3TejziXF8Isdw3TfXWib0Vq0tkxzY9cxUOmWOg=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=NxzFIlt+Ao36fviXE6iu2/RbeSlDx+IU7Gp9DgTVMzP6HKfGi8Z6G3idN19/5PaYZ
	 9gq1T4UnTS2jtkYAW3fXgbNBNtggP1KulnRgKQV8ZqEQmzhkuB7k3BhR4/1qGH3Wv3
	 oYs0kyMqTQWx+E3v28sTBEMT+x6NvkowWVsKL8Vo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CF98F89868; Wed,  2 Dec 2026 11:34:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 02E4DF8985F;
	Wed,  2 Dec 2026 11:34:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5B946F8026A; Mon, 30 Nov 2026 16:21:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.23
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796052081;
	b=fvtzXFCiszR5qqZxwEubsOiBBic9rXCN5qkU8V+fOJafar91OlO6M2vw3e2KtLcBMiCD
	 pFHBWEFQrfTvHAoaLONPfo9RUsZOE57d4UFCf2vg0i7ZpGx5WAvRIfKt6fSOtwBm2tuHE
	 IxdpFsLYr4mpJ8SMwoXVONR1ag8r8J5urYy/g71QuJo5ASNBG7r2j/6hX+FdCNv2lrz/T
	 VxHN8t0Z0015HT8EAqycMPp/tPTii2IWwdhNOna1PsO+OjWj3RU4NkkfXulChBEkvYE4L
	 WGcl1vHHHVLtRlSEYfowacN/eVIPBoDTXumuB01P4oYDUxnQJUHvW0eeQAQwm+f9jJg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796052081;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4C5WQ3TejziXF8Isdw3TfXWib0Vq0tkxzY9cxUOmWOg=;
	b=UNQzzmQBw/m6a4BB9qm5dH9tO/oTVon6Aa8twoZHTl4ShWLBmQth+o8+v59/XIonhrbI
	 UA8EuPbRuOEYrDqTrIyOMdmaABkCn126IdAD2JoSo29dRQwn7xFpW8mraTCQLsu6XaLbB
	 2yXOIbp6137+dvPYC3m0GDGEBL3KE8/Tn48PEgolq+CS9i0tTmjgBwozzUMwLKPFW2CtH
	 C7cfuLPVrM0cH4Z3rHj1YcGoxzFU8jP64r6whS4bdsrgAy/SSAnlrBBDaT4E2hDEtLj7u
	 x1zEJqYPIREbZFkkm5bEYMvwjjXaLiKWhyD+BHem6CKpbnSLPWYJnaiI8XpNPpL/sMw==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=gjt2y8tF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.23
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011023.outbound.protection.outlook.com
 [40.93.194.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A6411F80152
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 16:21:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A6411F80152
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=gjt2y8tF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lm0WhB5pEGB+XkNKd/I7NFM8GHRi+nYKU3hcB+O6bCCpszCMxq41mt9pcwaGNAl/ft7xXE9zQ/1tatky1bS/JUZqvwfGPu0dFhkR9+X3MWIRdUz6dWr66xBUYVJBNoTBMzNuUT6x59wNd0yJPdyOFihxq7yeiZlaWzmDz04TPDTDJjg4auaDnYmMtKPbMOziXtRyKz4blgbRN/XVlQucrCb09lh1N4UEbvf/wemvdbLvDDZFrNKlDuT8M9WwQ6kQB4c7axPDwWiQ9QnihAC2fCVsPa0c9OEjn3tNnqmg5OGJ7vGCEBrysGL9aNvuUqqkPvXxA64w5KDCOq0wz0PCxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Dt8N5IQN7uQKJl2qjtI3RRD6ILb1Sdgp7ERUotrWc4=;
 b=MI2De9YWnx6lGlZlgU0G8I3Xi0b0D93nz/9EkaSASf/O1s+krqg00vMYRYc4HTdwSliBUnyo1HTIixg6j0o1UQnfxd+ApRMrzauZnv0LT1O78qyTHnNeIrUssHwpO9KGewYhhiYa/EqFuI9gLHmDsIq6EklQoW5jIQVLZyPNmV3NeJExbp0UB3r8GpTaUMuZi5G2NURAo6GC3rN9N9iwHltFcCLCMvkhi7IVgVsuSsGtAZg5n3n5buOeYEJZAx2jH8GemBZsJ4KvNELmKLRVLtQVgEhY2jKDmf1SpgiSzCq+cGMlQXXPdo2wjbV1iW2JzsFqTJDKrFn1i1apUfrS/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Dt8N5IQN7uQKJl2qjtI3RRD6ILb1Sdgp7ERUotrWc4=;
 b=gjt2y8tF+2/guL20Phv0vWHj87zutRVUiUCa093fDpSktyDn4D7wVaUUp1nmXjPVaEpButs/5U0g/umKgD5t/oqOn4SAq1fys5OVBMjoAzarZJHG70IWw0FiVarda2UK7pCY0KylkUKSKjYZjXA1WMggAgr6XJm9GOYRhkSGEUc=
Received: from BN9PR03CA0406.namprd03.prod.outlook.com (2603:10b6:408:111::21)
 by PH9PR12MB995114.namprd12.prod.outlook.com (2603:10b6:510:426::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:21:12 +0000
Received: from BN5PEPF0004698E.namprd02.prod.outlook.com
 (2603:10b6:408:111:cafe::27) by BN9PR03CA0406.outlook.office365.com
 (2603:10b6:408:111::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 15:21:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN5PEPF0004698E.mail.protection.outlook.com (10.167.245.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 15:21:11 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 09:21:09 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 09:21:09 -0600
Received: from amd-r9.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 09:21:04 -0600
From: <npoojith@amd.com>
To: <broonie@kernel.org>
CC: <alsa-devel@alsa-project.org>, <lgirdwood@gmail.com>, <perex@perex.cz>,
	<tiwai@suse.com>, <pierre-louis.bossart@linux.dev>,
	<yung-chuan.liao@linux.intel.com>, <Basavaraj.Hiregoudar@amd.com>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>,
	<Richard.Gong@amd.com>, <Vijendar.Mukunda@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Poojitha N
	<Poojitha.N@amd.com>
Subject: [PATCH] ASoC: amd: acp: add RT766 SoundWire machine entries for
 ACP7.F
Date: Mon, 30 Nov 2026 20:49:42 +0530
Message-ID: <20261130152104.3803413-1-npoojith@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698E:EE_|PH9PR12MB995114:EE_
X-MS-Office365-Filtering-Correlation-Id: d5ac9094-d9a9-4791-bca7-08df4ef590f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|6133799003|261009223027099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 
	xZdVNROtc1jw1VJTXGPXm/6HfNc6LPocL/lDu8hLOpVap2dK+Ni0oyx/188YdLv0AWY+XsWuaGJ3LTbwo/u19O7ElApjzV/d73TEG0zr2EFsPC0rLGSvXg3KHAjBPATzgmhDuVLCiAqKdPP2bFMm7R2DvI04NtGct4PXJRC+YNoepv8WwSWA74So/8GS3vevBZMIr+I79NXHEaF9CgkIyj4y/dyNOjJvRfSIHoUwTcjY2k5tcPXwHroqUPj7KGmzCesFWMIJ+Htaq7HG+qzUHYDpdQUgT58sMNme3+z8FdeAzPI1wRzU6sDiSWNFHeRuiMwv3j97gvgrE4VF8r7pYP0UlegvppliZbhqwPjghQ3HQLQh/OBTR6dRuOt8fTYuwclhooC0qMyMSEZwC+dqtymyIz6FrwUvS4bc/6DTZb2rCOmWdV25W6KZ6GE/zc09Vv9SGn1QP3dNevb7IH5dY1oJ8RTJqcMBgvJjhElDRVloPH8TI4ScqDxdCxH7Jffbx8z6HBr7BfC2RO6iL/W+yzevNdth7pp43WhcEcr0yMkNks6Lg7NIR9yywLlbHVZsaP+u3RgPVkW8ixAZ4cxyEz5x16zPPxOSN2+CYuv+zJkal7srgqiKGQ9dd/4nQ68yMa7AwVInbXwZr6OupakEASKZLfMHACtv0qLqS7uMs+v5ygpVrvSTWPEVoWs/iynRszE+wizm2gNlJ2WMCI89UA==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	rQiUv+jOAgejd9I2Gk96oKFhdp8XB3ePlnG2Y/g3IQYjJooKlT6vVfDfAuEIHF5vUoMlvOL9M6hgdBZNspRXM+lZ1O15cx7pQcDvESS0gBKRVevRU1cssK4zyFk+LvwBC+HcxotJSMEIb4h6GNKGRkOppHm6JHlSNHx14VCkNi16C2KQ7tK9cM/pyxv9viTi3NxM3CCkmSZ/g25nbded+htXBuZwuMZVqHtIYpyIdzGiSTZwd91r1xYY0zpMaEXWv0cUn3MvUql5FPVGdATTBhqm5/F+ajn5zXnITBJeqX1K3dN1aY4z7jtm5cQWvW7mZDbmoH74gRrxPNrtItfYImFrruHkxMmkZ9CQ/bVZIdBIYVdzswKsFo9pgMXGBMrRgknr95bQqwq7DWV1+AOMcLR8aM8rHHOcrW5vUPTXUOqPSI8u0Mjhc9mIrUjgQ3Se
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:21:11.5695
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 d5ac9094-d9a9-4791-bca7-08df4ef590f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	BN5PEPF0004698E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB995114
X-MailFrom: Poojitha.N@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SASJPL5HGSQHI3VWXHRVYMBDV5EV3IGF
X-Message-ID-Hash: SASJPL5HGSQHI3VWXHRVYMBDV5EV3IGF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SASJPL5HGSQHI3VWXHRVYMBDV5EV3IGF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Poojitha N <Poojitha.N@amd.com>

Add RT766 SDCA codec support to the ACP7.F SoundWire machine table.
The codec sits on link 0 and exposes jack, amp and DMIC endpoints.
Add adr_device and link_adr descriptors for the two supported RT766
revisions, which differ only in the version field of the SoundWire
device address:

  rt766_VA0_l0 -> 0x000030025d076601 (version 3)
  rt766_VA1_l0 -> 0x000040025d076601 (version 4)

Select SND_SOC_RT766_SDCA_SDW from the AMD SOF SoundWire machine
driver option when SND_SOC_SDCA_CLASS is enabled, since the codec
driver depends on it and a plain select would not satisfy that.

Signed-off-by: Poojitha N <Poojitha.N@amd.com>
---
 sound/soc/amd/acp/Kconfig                |  1 +
 sound/soc/amd/acp/amd-acp7x-acpi-match.c | 52 ++++++++++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
index 1b492a9ab582..23ce610eabce 100644
--- a/sound/soc/amd/acp/Kconfig
+++ b/sound/soc/amd/acp/Kconfig
@@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
 	select SND_SOC_RT715_SDW
 	select SND_SOC_RT715_SDCA_SDW
 	select SND_SOC_RT722_SDCA_SDW
+	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
 	help
 	  This option enables SOF sound card support for SoundWire enabled
 	  AMD platforms along with ACP PDM controller.
diff --git a/sound/soc/amd/acp/amd-acp7x-acpi-match.c b/sound/soc/amd/acp/amd-acp7x-acpi-match.c
index b71060c9ecb0..a71f8a792996 100644
--- a/sound/soc/amd/acp/amd-acp7x-acpi-match.c
+++ b/sound/soc/amd/acp/amd-acp7x-acpi-match.c
@@ -131,6 +131,42 @@ static const struct snd_soc_acpi_link_adr acp7x_rt722_only[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_adr_device rt766_VA0_l0[] = {
+	{
+		.adr = 0x000030025d076601ull,
+		.num_endpoints = ARRAY_SIZE(jack_amp_dmic_endpoints),
+		.endpoints = jack_amp_dmic_endpoints,
+		.name_prefix = "rt766"
+	}
+};
+
+static const struct snd_soc_acpi_link_adr acp7x_rt766_VA0_l0[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt766_VA0_l0),
+		.adr_d = rt766_VA0_l0,
+	},
+	{}
+};
+
+static const struct snd_soc_acpi_adr_device rt766_VA1_l0[] = {
+	{
+		.adr = 0x000040025d076601ull,
+		.num_endpoints = ARRAY_SIZE(jack_amp_dmic_endpoints),
+		.endpoints = jack_amp_dmic_endpoints,
+		.name_prefix = "rt766"
+	}
+};
+
+static const struct snd_soc_acpi_link_adr acp7x_rt766_VA1_l0[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt766_VA1_l0),
+		.adr_d = rt766_VA1_l0,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_adr_device rt1320_l1_single_adr[] = {
 	{
 		.adr = 0x000130025d132001ull,
@@ -553,6 +589,22 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp7f_sof_sdw_machines[] = {
 		.fw_filename = "sof-acp7f.ri",
 		.get_function_tplg_files = amd_sof_sdw_get_tplg_files,
 	},
+	{
+		.link_mask = BIT(0),
+		.links = acp7x_rt766_VA0_l0,
+		.drv_name = "amd_sof_sdw",
+		.sof_tplg_filename = "sof-acp7f-rt766-l0.tplg",
+		.fw_filename = "sof-acp7f.ri",
+		.get_function_tplg_files = amd_sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = acp7x_rt766_VA1_l0,
+		.drv_name = "amd_sof_sdw",
+		.sof_tplg_filename = "sof-acp7f-rt766-l0.tplg",
+		.fw_filename = "sof-acp7f.ri",
+		.get_function_tplg_files = amd_sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(0) | BIT(1),
 		.links = acp7x_cs42l43_l0u0_cs35l56x4_l1u3210,
-- 
2.53.0

