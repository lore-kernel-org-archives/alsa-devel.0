Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4B3606E123
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kG1L+H4b;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i7dTjHv9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 40B31609B0;
	Mon, 21 Dec 2026 19:07:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 40B31609B0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876476;
	bh=2EzIkYGnKmk1pmEouWrFEF04NV8dO40epd8EnN7afkE=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=kG1L+H4bNmkxUDOAPvRBDfGr+lZ01OaRsRvRLp9wMhn/cazv5mUx0XWPjx8NKKWgX
	 t73Qu7PQzgeuJPaOI9EbDJvUFRcBLygg6x+V1BVk1l7e6GANnZeNOC86x66znObEAI
	 nHYA+iz88kKtzJId3YVO/7iIQ/VgmbkLA3rCoIow=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D8180F89741; Mon, 21 Dec 2026 18:52:38 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1A697F89734;
	Mon, 21 Dec 2026 18:52:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5321DF80538; Fri, 18 Dec 2026 09:39:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.50
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797583164;
	b=ekcoxWF3wvfETQGRI7c1sDX1IH4T7RO6+3TaJocWZ/6NeotNor5slMFPzAGcUyDM8u4P
	 zOkN7ATCSwXISA2u6ZM9TAOJca95SS6DNVIcb2RKuXNH0cScqUwDo4OVXcV8MNmJKV1Mn
	 7xoXLUpnI5x92L6Mar/faGXOyzfsm0qUt7bw84YoSSYcoIvblAfEA4SSiGBwhjKg8qnOX
	 NKQ1/rfECYpe2xQSdZysaswoVWvkzhZc1LPUh8X2SQ+98ChsDI2EvpRqU+OidBHN6e+7E
	 HN8kACIBgjFk7hqFkKqmg19wloAuRQQ1XapYucvTb0QslptIjZnrKC5IfYwSXX8bTvA==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797583164;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2EzIkYGnKmk1pmEouWrFEF04NV8dO40epd8EnN7afkE=;
	b=Obx6iCa/BzTde/ffCVYCucFTMweBKogfwjC0vZreuGu2Ae2XZBzwyzeXGaL38EgRsR5K
	 mxqHfAgRwQcX4mdLSEjcVLQHndBAmycbrM+cv4kIp8fWeGzhurDBgAYgRWqjDlSpoq2K7
	 3RLvISrZiRZQDWzXSPqrvWbHpYvNS8QzzMkTgd+8tQj801mdVoYBP+wSf01itwHbue2Ga
	 8L1YzhTRV+Tb2ykCcxa0S3oFkZREJkGPgqcPWXiPlimuE8NEs8SvT6DLJgj13z3uxScak
	 p0W/A+sAXuNggvmUKBuRdb6Ai7V1sJFASPWH0AQ5ZhY8w2Jg7/Ex36whtTHdgqkSI5g==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=i7dTjHv9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.50
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012050.outbound.protection.outlook.com [52.101.48.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4CC30F8016D;
	Fri, 18 Dec 2026 09:39:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4CC30F8016D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=i7dTjHv9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQ+jjRhlXUIAAID29N/+2K7ywfS4JlpUIhh++lGOthcdjoVdrgYtarn7pbOAKb9s9GdutWizKU7DcGj+6gZWjsolxkM8qETZhclO14o2e2V4eTPAzpaOY7iVwZhzIJuo40MEWlqlRu2016ZuOxV7aWpfwYpEA1BpXEMTtXChCHekuY1hqUw2m4s4LBepK3a9luSZpbL1H/C81is4OmCGvEe4wKOQA50xGLEpgevttKVkyPvwDjo21AX33NS0gil2xvgS8fHyosSEU2Z2ttSQ6Gx60pMqU9N/mYIuMcb5H/x2aVh4KVgwS2mZAtuy05vGYV2+Ff6417AxqJMxbPd8MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pgUnkVtjK2WUn7RQ5KrF6pSjyi8EmNXXO/xwu6SxFM0=;
 b=XIISiWJ4rEsUaDnnj1IzpMf9l8yTcdcHZEQT3Q9FNfNXIgnMbvl3Qj2WGyYvPvdNtABAR39yoSOlRci3O4edbtRDiiZWofQti0/Rm63cwIxBHFQL9qmykRwzhadyyY+Vl4MRUa2s2OGBo9T5KqPyccqio9omrGp2Z5/EqizYLNM7NKv/CIi/H/HTIMEK323NXdDLJu/lEVjQQi5rNx1nuDvKkXDTUuGB4M4xW54hxcz+LGo+K7PdEE9Rl7aPzfhVrCk7qMDERK7hZw+8ORIIf1N3nHREeE9rodCgaLPuI62Hjiy4xMfeRM1OGZPaS1qQocgzGy4KA0GdK2qq2D8TDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pgUnkVtjK2WUn7RQ5KrF6pSjyi8EmNXXO/xwu6SxFM0=;
 b=i7dTjHv9K9xHt3ez2Vt7kMjf1RxspcZ/MeElzQZP4ECMy9GT+XzqSPppccdmoOQIW9Q4XMLJHFYHOuZMgs7nHkuARApZvmrJgy5p2DwCHd7QDS15dlg7mhC/gJmyguSuUnyhbqby+Q+MUTLtqicBgx6V1I8+H2QYH4kZkxJCS1k=
Received: from CH0PR13CA0035.namprd13.prod.outlook.com (2603:10b6:610:b2::10)
 by DM4PR12MB6543.namprd12.prod.outlook.com (2603:10b6:8:8c::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Fri, 18 Dec 2026 08:39:14 +0000
Received: from DSM2EPF0000000F.namprd02.prod.outlook.com
 (2603:10b6:610:b2:cafe::62) by CH0PR13CA0035.outlook.office365.com
 (2603:10b6:610:b2::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Fri, 18
 Dec 2026 08:39:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000F.mail.protection.outlook.com (10.167.23.9) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 08:39:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 02:39:13 -0600
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 02:39:09 -0600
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
Subject: [PATCH v2 0/2] ASoC: amd: add RT721 SoundWire support
Date: Fri, 18 Dec 2026 14:08:51 +0530
Message-ID: <20261218083903.776845-1-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000F:EE_|DM4PR12MB6543:EE_
X-MS-Office365-Filtering-Correlation-Id: dc4835ed-503b-48d5-754b-08df5ce26596
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|1800799024|376014|82310400026|23010399003|36860700016|261009223027099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003|11063799006;
X-Microsoft-Antispam-Message-Info: 
	6Xx7Qp+LR0FB0PF0c9gV9Nuw/LBFA687sU3XWgi1fAtXQB6ofeb1CqBN82li+E4wwVOq5Wbnqy+09vGkjZ4ZLDuSom0BvleTl/V5J8JAmNePuHe6N5w3rx1THjK+2c9/Z3mV0DuCS7kvSrceOGuKt99NPikSJHk0pryaLcnREXuvcwUexXnhK0fy4oxWOQnTETcYWdEF9irxB1DASEh5W0ta8WPLbRtsxhTq7duKmLWwaJ8xWnA3Z3/cMLZ0B6SZPxE93huZsDdeja07pjvQiqlMM2vGVZNM2bBDOo0puxiRqJVrTFvL+gL6gXUGSj9uYjhgTOWJTmvjflUQ14P1VYl7Teqt4BflfZ5TPcV8TWCiK7fM0dSgJBulv3M9k60i2N+136abjlPGSCJTHhL0wpixQCKMFNDYdw1A8BLfF8Q/Ii4+aj8y+kH1LQUlJ6TE41YEweIjTjc/n6XGKNXJa8WM/EPs+01ohkKnBrj7IAgC9lCvBr0t8o7lP1m3XbNPn3+z/lYjFf78hERqUDM3A4Kp1jb2r9Hj2Ga/0Fz/xSotSyu9PZUv2Y1x0N+Boa/bSvhB3aiHNOfkQ+Tac0ce5tgWpVci84S5APRIhxnlfOUfNKRVWggUMjkJiKdfnxwone+dl3djNPmwkiUjd0xSmHE/xsEHT14dHQaMmfgl1B8JUWJlTXvABkhrIDkfotEsbQRpXXEpZfPGW5L1G/VkPQ==
X-Forefront-Antispam-Report: 
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(23010399003)(36860700016)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	d1/r5G8CIgU6vVwhI8yPUZgiak6beqDNgTuP+Ei5AaFD1OjpgWpxdTawpInBTyJ61sqVW8Mq2Yeo2u+Hx5BOUElzuicyep60Dl7h4Nm4cxQO3fUMWdwQC1YVU49uPTZNQdPUxrPhVh48o1kA3uX3FjYmp9SH53KSVDuPBtpWF9hOFMr0R9KmvXOfMexXD9CZnYKgZzPtSOwMEvDDQ5qM3Ow3i3eHywZOEO8pT5oUCiilnfp6nqrS0IWSK8Mglrn687PKNCPAgi6nbIfaDrIhUctMnqz8ppu+myM/XRNYxARJ3j5hoV54u3BaluVSt+1uOa9uK3nByKKPVfnAmoNY+ex78hJ2A69V6euq+3xc8ylBcXNq0JiS9TGee5Td4E23RDWQ1SScwo1QgjnDj9FuBi1oplCNYYMw82MmKTenthFLTyNZ3I2tYP0y+sglfbEz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:39:14.5866
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 dc4835ed-503b-48d5-754b-08df5ce26596
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	DSM2EPF0000000F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6543
X-MailFrom: SivaSubramanian.RaviSaravanan@amd.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 6DYE5FRIZ6YEYC3TYOTKLNVMLXEJY7QL
X-Message-ID-Hash: 6DYE5FRIZ6YEYC3TYOTKLNVMLXEJY7QL
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6DYE5FRIZ6YEYC3TYOTKLNVMLXEJY7QL/>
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

