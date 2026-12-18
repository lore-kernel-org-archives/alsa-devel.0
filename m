Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D804606A659
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QdB6TRUU;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X+QvnZnq
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A77AD60A9E;
	Mon, 21 Dec 2026 19:09:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A77AD60A9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876570;
	bh=M/JiqhGqaUfOni1OIO6Yp+R8dR0Nlg+bxO9qXAgwV0Y=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=QdB6TRUUcRrneYp0Nl3e9u0Vi8K2zzJ3206NfiORlLWsLHSPx8kIRAx5u5+DOlebq
	 T81tW0W/yXewH/OcwcHBfj4AW+HVyjfAOdXby5fCcoCDmewEefHBBVw2Zm1+xW2EKE
	 LUDlAKHuV5mQQxevHtYn9TtTb0KNhq/AuEl/uFX4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A8244F8991B; Mon, 21 Dec 2026 18:53:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C9FEBF89946;
	Mon, 21 Dec 2026 18:52:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D3A33F80538; Fri, 18 Dec 2026 15:04:20 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.31
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797602659;
	b=O+qMgtT3/MeCyTAqX5KQZXCdfd0Mp/XtlGObwuSzMthJQvHjQjJTpA6+gbpI0W4x5F2T
	 rD5nlUszT3Jv8bxosF3wLW6Nx5RE7jhNmxKz6mWAQvTszuiGkyBGJZao0Scy55sYf7MoD
	 vlFh+wpcTepb7wgmpQoacNWsa1PqDx3Iyx2qyvdLJVlNgvcByZxK8IP827SenOAFZyvkt
	 Km9axZ+Gw2W0yj8Hp29hy260mOsmjggYRPEluYkiRAEsvZWLefWQO2Zswn/Nj1b976REI
	 Hn6NKZoala3+KuW5yFhbDnA7GpqZ+96x3ejn9RqSancE8eVuaAuOIWqMbuR0clATLzQ==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797602659;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=M/JiqhGqaUfOni1OIO6Yp+R8dR0Nlg+bxO9qXAgwV0Y=;
	b=TcdWvDxIiMorxbuyp/YUHjpM0UTtwbBt89KPx+TDC1c1ttMpj/XFiTDSUjIVRFd8NgY/
	 NPQlTmy+OMdL65/zozVcpta80+nPANCF1TeE8A3Jz+RRCPbrPYr5Yf0yOcJloeGyZfdgd
	 n/RSuKhapJKnGNITUB+pCQfeDSbcUvcWIoHcyO5d/FyQPB0sfIQSQZQxYN4dTauDkL4P6
	 o5yg91ZVsknuzvXX9kmBa6/5SAUiqp8eLGssv/SXbsEZQ9ORrl484k1INzriqSnh2ExLA
	 bk/M4MoXvXDDS8CcFOSUKM8UDDSrPIra+6xspxxNEYrKPrXr/ffH8LfpPnrDQ5UQGUw==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=X+QvnZnq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.31
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010031.outbound.protection.outlook.com
 [40.93.198.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A3BFAF80518;
	Fri, 18 Dec 2026 15:04:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A3BFAF80518
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=X+QvnZnq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=obpVh4LuBOR3vH/FJjYVPUSVb0IHu4xdSYSUmRunalqKmld2+3EHDQjJxHQh3E1n5LEMXrnXwsIbjV9pDilExxoZRMDvL2Ssd1s9BrnvkdQ4WJdIRNIGugwfuk1PxAvEOlssuhFGVLY3jaIzqMifPc6GhPWESgIY14lSmE+HWF0pJKFpTqefEd6W21wVWAcV1oZiosZRjeLo7oDy3jv/wN2pUPq3Z0j/nZr+25mCXOYR0SSsHRS1lFBR9ZWkrMMmb7vLK58CV9k63gEFw0VkI40yL++CdgExm51VmVSxcSpOqld9AxSY1K5oKfTlWQNQ4IwTDsk/g33PrhkP6quaTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KYqByjsv5ZTE26laebnT8tpRmMao1Kpx2tTf+YweP7Y=;
 b=p6TVuMMeyWippWanpipLijm5g9+GFk6s23e9q3f4qtqx/G2P+SyR3JzMGV8u2PORO2IbfUP1xaOE8+gHpofFcRmuxKbtjT9OV1aiKYyMzOyF86M9YQGkS//00yQKKDkekidJ4qjPgdubWahJzpV+8aw7wcTsb+dm7zW+BZ1M0iDiLFJIanAFnmQAdupF/8aVgwLAfGUYMfA8OJo8xaTYNraH/Yr0/PcrNstR62LB7KbcLowBSu4QWxACZDtOeGcmwEPUTdZYrlFj0o2UEubBqHMldtRBmA84pFV9et0Hi5kOahmSN6OS1phttNLvOfpGTm4jvZEVT5+qr7zOSe+BFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KYqByjsv5ZTE26laebnT8tpRmMao1Kpx2tTf+YweP7Y=;
 b=X+QvnZnq8Ztlq6SCGLHDTSwB9x+OJR7Hp6J0hnTrF4L14xchff2RrPcyMYlO6sr1C4m1qCF01gCmKohnCnCNQ5Z52Qrk4IYd288W1m2Vkk1cJDx0Ywb866+eXI+KhntDVrdStN9KMZtmU0R651EDK53eaM2duK25+DqPGumoDK8=
Received: from DM6PR04CA0027.namprd04.prod.outlook.com (2603:10b6:5:334::32)
 by CH1PR12MB9600.namprd12.prod.outlook.com (2603:10b6:610:2ae::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 14:04:06 +0000
Received: from DS2PEPF00006E21.namprd05.prod.outlook.com
 (2603:10b6:5:334:cafe::2a) by DM6PR04CA0027.outlook.office365.com
 (2603:10b6:5:334::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 14:04:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E21.mail.protection.outlook.com (10.167.23.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 14:04:05 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 08:04:04 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 06:04:04 -0800
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 08:04:00 -0600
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
Subject: [PATCH v3 0/2] ASoC: amd: add RT721 SoundWire support
Date: Fri, 18 Dec 2026 19:33:45 +0530
Message-ID: <20261218140359.828020-1-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E21:EE_|CH1PR12MB9600:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dc8d464-449e-4bd9-26c6-08df5d0fc6dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|18002099003|261009223027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 
	DBMJQXjm4s64e2poNVdtOlGvk2cvKs93L65UUI7VbdeUdQCV4ZvMLw7YNoapuQ6edYqgdi00U+Zf3twPBgJLZ++UDvQkMGcihdaM75ZlUW4Di5ZmPD28wm4r59FlS2BL+RgVMxpgotnlTnEJYo7Y4qVhTB6PDa3aPpzbZodph7RyjLzHXI8D+JjOLBCOFOYx9tz9ir1u7XyaXjaOSmi9Xan9WY2FqtzZwzAp/lDAyVdjflRkQS0ZaQnSAuodR/d7QP0ji8vApLsaPwTJCSkYvH6U7AH6KjRQB2+A6gIQxpH5iaX7c2WAOA+EbRvs1nZvmIx4vLcsMC4+JVX4UJmsbC8bdp/vHX0LTDaewNOwSEOYP4I8UR1LNlhd4fDK83SNE+ra8u3Zk2kIw43IJ/earEWVDIhXi6wNBhYuDFLiU1RdcCDzOAh43pC17NWC2oav133B01fZlsBGGhppT7TplcKpqunph8aQl+t2Gs4RIuSd7Bf3hNNKJ7Odpolq8ieuKZpOr78FAEh3HnNYAqt8lfUCsoxEw/t2YEPsHQe8jrb8IU/3qOKdoT8YhRfhSO9GIcVpV2YEv9j91PU4jE65cSpUXfJbieC5/lseGiQNEUt4kuv7Ggx4dltmd6+pJhZZr2sbH+cUB+Yuk36RI6MAjtsm9uI60h2PooEXEc27cZM+fgUo9TmirI+lcQjOjmbI7GGe8xKmBXjnzufLzXQ8mg==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(261009223027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	nHNHqZzHoxF9c5MOgme2QcdBinXlvsRVIzHJrxY3ecMvdlODtk5KTypZC0g+lkTQIlQFW0ptX7zs2Ahw3u40yspDMIDsrvSNgEEWKv9blNWjAmOSbBduOtVutrbI6NCbgvaIlBhcD+KNtxT4AQZDaH2Jk6wDoKbZYtuXVRTyIkPxpMZZvNPDMRyXqo/ufUA82zmPx6vNC/ENEVvfvOV0AXVzxOL/fCwM2CgySE+Q8u493L3zBwUeHr/EdGSu2xzCV7oc3mn8FbZ/0DFUsdAX8B7dRYm/RZViX3z2Ysw8clI5F8yo0SW0SUED7haDVP5GHANiyu0096xLQaVIo1x7oT5mVQn1KslDP9/3bL2RVbUgPOh1zulJP2Sy4Q8BCXAhJi/NTzjIrQOoy+H2aVDbLye2vT8oiR3eua/YxXJILWzALsuXLIVsM0+kRdLff4cm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:04:05.1425
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 3dc8d464-449e-4bd9-26c6-08df5d0fc6dd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	DS2PEPF00006E21.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9600
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 4TD7IUMFXUY2JSGKO2ZBA5IQLKOBINHD
X-Message-ID-Hash: 4TD7IUMFXUY2JSGKO2ZBA5IQLKOBINHD
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4TD7IUMFXUY2JSGKO2ZBA5IQLKOBINHD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

This series adds RT721 SDCA codec support for AMD ACP SoundWire
machine drivers.

Patch 1 adds an ACP6.3 machine entry for platforms with a single RT721
codec on SoundWire link 0.
Patch 2 selects the RT721 codec driver for the SOF SoundWire machine.

Changes since v2:
- Keep the codec select list sorted by part number.

Changes since v1:
- Patch 1: select the RT721 codec driver for the legacy SoundWire
  machine driver so it is built.
- Add patch 2 to select the RT721 codec driver for the SOF SoundWire
  machine driver.

Siva Subramanian Ravi Saravanan (2):
  ASoC: amd: acp63: add RT721 SoundWire machine
  ASoC: amd: acp: select RT721 SDCA codec for SOF SoundWire machine

 sound/soc/amd/acp/Kconfig                |  2 ++
 sound/soc/amd/acp/amd-acp63-acpi-match.c | 44 ++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

-- 
2.43.0

