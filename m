Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DDD606E11A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CrwewliK;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1/BUBRGM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 18B9460ABC;
	Mon, 21 Dec 2026 19:09:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 18B9460ABC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876602;
	bh=cOC2hvf53XBDC69yn6zR/1jGEj8sayYw6fvFxpM5FYg=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CrwewliKzq07qoM3Af3I4NMVOKFKeDycOPXnEpZWbm3JHRshltzycgD/2ntX/6pRP
	 vPTxYC4lly2ByEyb8Hh9GvTiLCEnocsslWUSlVUKcDtbvaqFxjgfvZKWsgkB6KW/w8
	 nhBktaV1BKBIyezcN/Plwoh45KycpykA/A447wok=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EFBAAF89DD4; Mon, 21 Dec 2026 18:53:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 31AC9F89DDC;
	Mon, 21 Dec 2026 18:53:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B95D8F80538; Fri, 18 Dec 2026 15:04:30 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797602670;
	b=NHzctzu9u/aOIXhY9QZPVX4ANmfYMC7yptPo5GpAIxy3YtE/1RHf/SO4no4RvP/oKgfo
	 EgshkZh5ZBBXw4okmXqM3jth1PPjGTjh/m9huVmmilOwAomRAVDA4dW9PO7ixcpeuWcXo
	 mkU2K1YIqxHL+PZVkkP+SUVIjkz8iK7uL4UbCj/uvPH1YsTcgCyW0nyEaD4COW0IMdNhZ
	 MfGi/7pZOx9vfpH6kSXJNHZ8/Egn52AHtHc4EBwKPvGW98f6usPpz5UCir0nvduxMXxhh
	 G985/srfu2wd7ogbf/FFbOSYuy4dVZfRCLY0Zlquv5D2nBdAhmgdzf7rpKAudcYEnTg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797602670;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cOC2hvf53XBDC69yn6zR/1jGEj8sayYw6fvFxpM5FYg=;
	b=rbyE6zDK/HGd68CWexyqi3TmYCGN/aNe0V13L6FQfz4SBBYv7mPud5OpU6Zl9iPDYzDn
	 uNTfcq/NQmEmjcayxbv1jE2fV4x8+ivu51cZ7jAVpJNImXsar6iZsHRJx3AfmcEFvWwsa
	 aIekVTLVq7PQhn5MQgBopWMWFw0gbJJ+zJPq7ZBPwPCyJPlSMf9xORihCqXMjhrXXt2jv
	 iok7+IIf8RHDiwxUzld5v9Q9C034UdDZ9iapJuvn2hzY2qSzxLRYqycEGttLu+k4lsmxE
	 cD8/BGcq/7/jRCEJjvGseUThordw50SebY85jkzKLdvCDxW5ZHLiXfdLJyZ8RagKU9g==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b="1/BUBRGM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 9B6D8F8016D;
	Fri, 18 Dec 2026 15:04:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9B6D8F8016D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=1/BUBRGM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wtE6Iq06XSrLasnIE7y5zl1MY0S5bitYz5QxsZLCTd4m8McL+ZG2ub438Wi3dCBtBTITFNesh+n79mYsO+ihx2tomsT02YFNqMzrK0RaC0afndBKpX9RjAonR0qmeqO9mTYDf8afrWgjdlz+a5pr+4vZwZ+2TvZQUTIaB5tVUnRlAfUXrvwn++eOiAkyAma0SN0iEDjih3pGVjzX6HTmtxj1fXDFLyC6EffAIAVOD7/BHIwyikw3Nyi2m8iQt8SEgJTSH3avorJI7XEltndVsxrP1KTCDxfJKcdlg3RWRitx6DuXX50XoZxBR+65QOoIhMXL+mqtcsFSAskPanjmMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2ySd+f+SMDcpChbj9NxsKdk/kjvXDYwEontSQwAxxoA=;
 b=wxhzkLCubUzfDLKVgRK7cVr2QqkwjmvGA1zN8BPVbdceXhpwzXD/nmI9pZgxAoKFrLx6JgBTCnGq1eAR+OadtF9pOEi67PqPqPhqP+v1E4m1pnGRiF4BATJtDslcbwVCgble6g4oJYePlPfMLOzkiRm8XxViZYuwGB8+QOoyNHaFSc2Eoz3LXEWzpahSeiLSt4WoAh39cmyaneJ6rzVOuwJt+eRvLi146tFlhyX9piNCvSigYe9UcykUU/ljWebLDEtIiKJ3KftazjJOQMeFrxIK0KlGOaLiIIeBNmROX9+lkNgPMVrj3Zs+H9l8p++4UKxeZqoaSmvwVkf+ouexsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2ySd+f+SMDcpChbj9NxsKdk/kjvXDYwEontSQwAxxoA=;
 b=1/BUBRGM7VcwfCyqKFg90V/lnH72zhl4SUU4REnKPg5fpvxXAsaXcpEIeI7QXCtElxxWvimsunvp6ndSmiO3stU8MvDVZpWmsKsJY2nPLsVKLUTiubGK52FZRBwEAyFk88onJgRIWg5Tz8twvE40XWDe76VptToowIsgWIJzNLA=
Received: from PH7P222CA0019.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::22)
 by CHXPR12MB999219.namprd12.prod.outlook.com (2603:10b6:610:2fd::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:04:18 +0000
Received: from BY1PEPF0001AE1A.namprd04.prod.outlook.com
 (2603:10b6:510:33a:cafe::24) by PH7P222CA0019.outlook.office365.com
 (2603:10b6:510:33a::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 14:04:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF0001AE1A.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 14:04:17 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 08:04:09 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 06:04:09 -0800
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 08:04:05 -0600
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
Subject: [PATCH v3 1/2] ASoC: amd: acp63: add RT721 SoundWire machine
Date: Fri, 18 Dec 2026 19:33:46 +0530
Message-ID: <20261218140359.828020-2-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140359.828020-1-sravisar@amd.com>
References: <20261218140359.828020-1-sravisar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1A:EE_|CHXPR12MB999219:EE_
X-MS-Office365-Filtering-Correlation-Id: d1748fea-5f56-4196-57aa-08df5d0fce67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 
	PnEm20E7FGu8BBtnm93IzOIK9MkH9uQTbevBkM9J4p/Unhg+mcCM2NskABOBREMejcyJRgKYGmJCH1ymaGb9Xcg15UKNWQ85wvhCWMaq3ctKqjn1Uc2t9D9zCoas56xzyAIgXbCjCfQfkRx7UE2jD8sXbY83Z70J5f+vTTOmKKbWg/uxo15Ein+VQBkWgEOTwz9oE/RJkWrHZUbnqCZJKiCBsvNAaf8MV30dqRzdLG6zsDBQIXhmsW0q2FOMkCCC8dj3H7WClC3o8yt+ty61npAxR7liIQ9b6U2tLzG0H7ON5tumfSlw45/RSEoWbb3pEwpfyp8TyumbzuD4UC/eCgb0qsi4If6z1M/+alVwVL8wciQtAU+aGWV3Hjj0SoWKJPDAYL4BgVszcC5FdwxxXZjNEkrywyYynZOTxwrmrAOKyHF65fVmZDs8kdMlAYA6Yfo86AZFAovnzwmG2JgZN5HrTEQIfKq3fzdLNcP2m2+GtHezJG6pklTHg/1/4bmOB+BReg/bO4jQQf7UC6vI878eD/T5mHR5F9iKNnYjHf13Mx0F3b1x88g+8rZY99ca/9eZh3ssZ7adYRwFO/SW0jVdrCPnwQTM50Yjo8tS5OqqldtD4robujU/PbE1kTcl4m/dwcfBtQKRFq41flCnCpIAJxOa7PbUWAgSaGIkzqvdF3QRidjaINS7g8KJi0rVc8CXvXDmHfQlHLrQ9/VMlQ==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	vR9mWnJIEgadLARZW8EEOCnKyL9SQXVBQvJZ3iNgg+K2D5UwYNE1Y5byA8ICElB4jTInfDmTA8PtEJ9HB+SyXuf3UILCM3Z4aI7MXt3yM+YeLYcqwcgOhJXSV654ZN1cEVOCaDVMRCqFeoBCcvpqikxoNSJ/mUyTXpUkCNkz7j65sSc4ZifVmxWZ78EMMJrYIEajRoWPLKfb6R2QHYCKhiw6484OJaE2oJDYS8YSvvnqvo0PNp25mqdd/PJPEXbyTaKrpE7f81jNbZrKy0Tqcs6630FmixMTFK7lA8yxRqZBmSsUgbwqPDCtoyzG5+t/5kv24UKqGQWZPJHUezpn6CX6PfhSRF2O6//BzWlxWklvE3LFRjHnwpMUGURlrw3DFcZgweBbQHr1+pmDKseLbMH2hQKqkEoYsu1vzfxrsSuC3QrTx1paRCrPfIrNnEVp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:04:17.5422
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 d1748fea-5f56-4196-57aa-08df5d0fce67
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	BY1PEPF0001AE1A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR12MB999219
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: M5NQB7C6E2T2WOLUOQLR2IZIYEFANYDS
X-Message-ID-Hash: M5NQB7C6E2T2WOLUOQLR2IZIYEFANYDS
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/M5NQB7C6E2T2WOLUOQLR2IZIYEFANYDS/>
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
index 23ce610eabce3..71d727db2bdb3 100644
--- a/sound/soc/amd/acp/Kconfig
+++ b/sound/soc/amd/acp/Kconfig
@@ -181,6 +181,7 @@ config SND_SOC_AMD_LEGACY_SDW_MACH
 	select SND_SOC_RT1320_SDW
 	select SND_SOC_RT715_SDW
 	select SND_SOC_RT715_SDCA_SDW
+	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA
 	select SND_SOC_RT722_SDCA_SDW
 	select SND_SOC_ES9356 if SND_SOC_SDCA
 	select SND_SOC_TAS2783_SDW if SND_SOC_SDCA && EFI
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

