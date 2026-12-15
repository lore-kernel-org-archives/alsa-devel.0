Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE9C606A31D
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Wn589xQk;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=tL2usIlz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1FF6160211;
	Tue, 15 Dec 2026 02:23:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1FF6160211
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797297796;
	bh=A75pDSQi6eLandH9Yt5dGKjWIa2RjwRO2uzki9YmrTQ=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Wn589xQk+5GBcsz3idP9J4REJn0TjuG7DuPg8jhYLYrp7iCAEDJC57ehpsi5PYb5H
	 JLHLy128CppIXwgNQhxYrf/bLo6JUctIZ+m8jHGcPZNxZ1bEO8phmRM5Cy4ZThADdm
	 D6M44itGkUkEvB9tV3H7AM8cBhWS+qZgkdl921nA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2AA8AF806E0; Tue, 15 Dec 2026 02:22:27 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 61786F806E7;
	Tue, 15 Dec 2026 02:22:27 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4F85CF80162; Tue, 15 Dec 2026 02:22:18 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.46
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797297735;
	b=cdVzCe9Jl9iCwGDdBLRnVU0PyWOqWHGcJx9vn1PEOWUTiZ4vwoxtOaxyBvXglgJIBsVf
	 g+71fLU0P9CfrhT7ZAjLTezdEKP6Uh6id/2SeW7Eupnf034RxrI30sRCjt6cOMRvNu/vO
	 LLHO93ie0Uw0I1wGFEuAuhng5NHxqx5rZHWb03z/POlHM5q77Y2i/Kmq21DWepCAfpaHO
	 DYU5nVt2FkU3YiaX/wrhLyv4TFgMDP0SytnTKIkrFzE6eyD/pI5CsVxY1hz/zdhMww+XM
	 SYnBr/nv9Doz9ysdmVQxhTwRSMRBT4dniTwjkWI1JD4ugu1+7F4wauVopmcP3cFlhGQ==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797297735;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=A75pDSQi6eLandH9Yt5dGKjWIa2RjwRO2uzki9YmrTQ=;
	b=RIsFMsfEJZpetI/XU9FV+gT3lDzAqp4izXrjKaEP6Qsp2v51DfQxjfL8FWaDK7r3yddx
	 iPQJ3QEpEyy1jShi6ecBngac5poxlyNGQAP2X3jp1aubcDlZYvbNy2H90tACxXv3rcaVe
	 GtxT76a/dTKtJ7hz7qvaIOqG+D516UI60KkzawnM+gO4vid/EUMbm7XmTvgObbCJqTnF4
	 i9ULPRH3MDvP59RLNlo6x5qkxe1HNJOvEb4HGAfCiuAFLEoEqR9SUfuF/zlP5fDgBR5SJ
	 phT/QU2svRDMz+a5GUernTOCJnZqYATLrh7b1q61cO+mz6nv12SHrYmqRLu3h4nBb5w==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256
 header.s=selector1 header.b=tL2usIlz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.46
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11013046.outbound.protection.outlook.com
 [40.107.44.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1933DF80162
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 02:22:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1933DF80162
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256
 header.s=selector1 header.b=tL2usIlz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qwvP74epEmC2f3ABJo47xoPhc2Z4qkf7ZAOUys7MXMicqS02yTMFfRWajB4TWbxobbg5Z6eWEjc390k5kqT7am+dJBKjb90CtFnt0owMNf78r0WXS2j/7dKwIVDy42aF83Y/FYOHHVzdA+s2FxCvimVnR9Us5GsxmdfSRHItIqobgoNPGHLpwmN18+IYvtNgZ+LiiF6uoneaUfWFwMT+x1txnyVv/bKh/2YnI6xb+TS3AGt+CA91XPgDOB9vpzGhpnjYauU9sljHnorUARnyFOhYH3l4fFvXx9tFi8lXVSYFQly0wncF0czLXWXrg659jcZozsjABzfkbonSTL7njA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeLHDwIYBUX2Fn5YnCYe9lO/TcHD3BUU6l3W7NLbjMI=;
 b=S8FeesJ6Yo+azfer09aUfEvxNDSXhjo9NxcBWrXDI40pdCw54ZI9NleaWhf8YAZ+29EGZwtFvX39oWhs10NNN1ryLntCy7nOjjW98t0Js8Xpzl7xjgVd9MJ6tY4Jf3UYFoCuFXdt1MMsDbuOWwEteYbmATqfO70bzznEj6kn47493X1Vkts9HhaQCvjvD2V1LuG8/JySvpeBvh/+0Nth9BEMXTjMCWOvBlTgKG7aSko1dij/v4rICirszSIFE/SajNIPr9chJHoDPH/QfYXHdde3x49UKo7QZteSNUCLPjOB2n8iUH8g5HKPp5WCwQAEG1Gu4q6row/YiS7D8CQhnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 211.75.126.7) smtp.rcpttodomain=kernel.org smtp.mailfrom=nuvoton.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=nuvoton.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeLHDwIYBUX2Fn5YnCYe9lO/TcHD3BUU6l3W7NLbjMI=;
 b=tL2usIlzxxQKSgSYu/mUQoL0IBbvmUwnluggW1Es8aOQSMzw8Lq7XTjjyT/jRGf7ptyFie5S6vWiPe0Qi5/OYycUG1IZ3HNMkQH3lI1InTLpV+vY3p9LlPq2Pyk+zEjO6N8iPC7wAfgpYFft+Eb9dOpEsOFjg885r2zD72j7TJ/xPDKjaOZKgqW/ddsBLh/ecBMjs5fcH2RKDTl2yuJN38sZT71GkdKhEFMF0QCv3XQ0lYlvfs1iMY6+jqLMp5S02h/nSauvxeeTZYsAIuc0eel5tomI3BQXboQH1cKT0VSDaqM2EYYklpfrN5p5vQJyU3YSv/GjURjcxaoLdnVJbA==
Received: from SI3PR02CA0008.apcprd02.prod.outlook.com (2603:1096:4:295::16)
 by TY0PR03MB7240.apcprd03.prod.outlook.com (2603:1096:400:276::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 01:22:03 +0000
Received: from OSA0EPF000000CC.apcprd02.prod.outlook.com
 (2603:1096:4:295:cafe::3d) by SI3PR02CA0008.outlook.office365.com
 (2603:1096:4:295::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:22:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 211.75.126.7) smtp.mailfrom=nuvoton.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nuvoton.com;
Received-SPF: Pass (protection.outlook.com: domain of nuvoton.com designates
 211.75.126.7 as permitted sender) receiver=protection.outlook.com;
 client-ip=211.75.126.7; helo=NTHCCAS01.nuvoton.com; pr=C
Received: from NTHCCAS01.nuvoton.com (211.75.126.7) by
 OSA0EPF000000CC.mail.protection.outlook.com (10.167.240.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:22:01 +0000
Received: from NTHCML01A.nuvoton.com (10.1.8.177) by NTHCCAS01.nuvoton.com
 (10.1.8.28) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.61; Tue, 15 Dec
 2026 09:21:59 +0800
Received: from NTHCCAS01.nuvoton.com (10.1.8.28) by NTHCML01A.nuvoton.com
 (10.1.8.177) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.61; Tue, 15 Dec
 2026 09:21:59 +0800
Received: from localhost.localdomain (10.11.36.27) by NTHCCAS01.nuvoton.com
 (10.1.8.28) with Microsoft SMTP Server id 15.1.2507.61 via Frontend
 Transport; Tue, 15 Dec 2026 09:21:59 +0800
From: Neo Chang <YLCHANG2@nuvoton.com>
To: <broonie@kernel.org>
CC: <lgirdwood@gmail.com>, <perex@perex.cz>, <robh@kernel.org>,
	<krzk+dt@kernel.org>, <linux-sound@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <alsa-devel@alsa-project.org>,
	<neo.chang70@gmail.com>, <kchsu0@nuvoton.com>, <sjlin0@nuvoton.com>, "Neo
 Chang" <YLCHANG2@nuvoton.com>
Subject: [PATCH 0/2] ASoC: nau8310: Propagate clock config error and support
 NAU83G10VGT
Date: Tue, 15 Dec 2026 09:21:55 +0800
Message-ID: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NotSetDelaration: True
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CC:EE_|TY0PR03MB7240:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b3d2afb-8890-4e84-0712-08df5a49d279
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 
	OreVUQY6RpOfQou2S3QRnm3lJswHuEAfgaug2DmUbOfP35WtLcV/Qm32IEpFW38Snqy/sqwQMYXc6oMD0PIdruP8KVcKeXbQBc1F37/olwETL8Sls0sn0feirJYA6zQgDSaf5PYU4o0VpHeX1HWKVUGJcOYtYKnK/UG2pylPFQm9zofgUt2BvomkH4ztmG3ubUoH/12t6TXLBs1Yl+lGqRm2fsFc8MB8t7DIXmKQQU8gTtcxtkfZUlcEMD4kAZ2jvSty4DKDhD7W57YdURgDjbKBJUogrCdaB3ikNQIc+4ZgWRpamFM3v7egxwiUY1VfKPxhxW6ErIDtBSbgd0lKboRRI9n1to3h1XJ50RK/F4n4+M2YT64+W2B4RGB+A9vWbRCaKlTxCVGtnF+45bFL0XyO/0QgyOytOaMiYgVuEDa8e6obmQxsjIHKErIzd1PGhNTD1JPCp8RSiHxCJ1Wb1dWLy9ePrePO163WF8O+CNNhj88g6v5P53N4ZxnSwH/W6lAaovVYlFYSQnuFba/88PySQDCxx39bYjawpmUMbKehk5IjO/WACPGx5GUQU5J9Hv0tX9lyHHh49Uy+cX8FM+eLediBuEHbj/6eS7l/jkMGwvlDPrkbx68gTJdy7b8oc97w2CplPQwdRYzTl80GZuJXbJN/OpG1y71rUISPTwt72BiIxBCKeuw7dblfGw+NL6b5mNohhn5FHmaH8gcElg==
X-Forefront-Antispam-Report: 
	CIP:211.75.126.7;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:NTHCCAS01.nuvoton.com;PTR:211-75-126-7.hinet-ip.hinet.net;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	oxgeT39bga0qEIIrCbjiBU7V+vwcQgT3ZKn1RBNepy7NYn5aL6A5KYHMIT/c+VOUbT2T6OSoqoHEu2d+FbO90eQ3sLMopztPHj0yVxcDy4PL3j5TrbkUglOGDweIdZ5HlsRhGuYohUkRRgnnzlHiU3xPhpjOUbTi0SjIca48gj+D9ezMbp05XHyKoepBO6nUxKtS1l7JBJ3GFaEprDo1k4LoYcGW0aYDaaZwDnVp3JhSIZhN9M1T965Zj1qQ7uMkJfFkUVJpbFCBWAN2ILY6wBFf2oRoAXohaGdMYUIUU/BcHFJABFvJ0WYXECkjMWdIvMQlQyvANYLEL+DtpZtjG9zR+f/fEa+Sd6fopVXMk5L8sc1e9dU0pEASvr7CRgFh4c3/BHnHhC4ukv3qLTwiAn0Z1FfXQ2I+pEgT2zQeCE2H+v9CVRElD1Zw5ftiQjBm
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:22:01.9127
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 9b3d2afb-8890-4e84-0712-08df5a49d279
X-MS-Exchange-CrossTenant-Id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=a3f24931-d403-4b4a-94f1-7d83ac638e07;Ip=[211.75.126.7];Helo=[NTHCCAS01.nuvoton.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	OSA0EPF000000CC.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB7240
Message-ID-Hash: 33CRMF5R6EPXBBGSKVAG3UJUZ2G3D3D5
X-Message-ID-Hash: 33CRMF5R6EPXBBGSKVAG3UJUZ2G3D3D5
X-MailFrom: YLCHANG2@nuvoton.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/33CRMF5R6EPXBBGSKVAG3UJUZ2G3D3D5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This series addresses a minor error-handling issue and adds support for
the NAU83G10VGT silicon revision in the NAU8310 codec driver:

- Patch 1 returns the error code from nau8310_clock_config() directly in
  nau8310_hw_params() instead of overwriting it with -EINVAL.

- Patch 2 adds support for the NAU83G10VGT revision (0xe2) by selecting its
    configuration via silicon ID during probe, and set ACPI driver_data.

Neo Chang (2):
  ASoC: nau8310: Propagate error code from nau8310_clock_config()
  ASoC: nau8310: Add support for NAU83G10VGT

 sound/soc/codecs/nau8310.c | 84 ++++++++++++++++++++++++++++----------
 sound/soc/codecs/nau8310.h | 11 ++++-
 2 files changed, 72 insertions(+), 23 deletions(-)

-- 
2.25.1

