Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BA6606A31D
	for <alsa-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=XlLYwJ4G;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=gp9nO9SG
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9D39460202;
	Tue, 15 Dec 2026 02:23:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9D39460202
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797297814;
	bh=CvEYSMGIeXE6vHx/QoiMgUTptyV7zAwVtxgXk5LdncU=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=XlLYwJ4GSXADLEJvrKwyOV3KB/FQZuxilThzz4yr9oHDgZdKTdnq+i3CPZ7uF6GgR
	 q6Ii8O0WPpd89wwTr1PMkh5Pj0bnPdJwaTaQt8PJ7b/v77SLAkuEriOdWWNFn3jaRn
	 6iQp2XMepTScCPYzWxXI5FMZpfiwP+qIGQGIVOZ8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4A78F80722; Tue, 15 Dec 2026 02:22:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 120FDF80710;
	Tue, 15 Dec 2026 02:22:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4DF3BF80568; Tue, 15 Dec 2026 02:22:20 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.13
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797297739;
	b=J1xiIR+hzDDEuXjDYFT8+UzbHo0owaAXBNlx4mBf5npP7K/5D1IySQd4NG1NluSsF/V/
	 U8m4Alxwu0ksFc+JlLXvKq587XafRNz0JurNDbxjk2mYdKVtbNZaK/p/K1ZR6WVuRv1bC
	 1ZxD+wCN6BiK2tNu14r/08lmPgZTK44kRCfZ1CQKpjtPx8xvWLL2TksiipIc78jNSJTXT
	 X0wJTL7qg2dK5rc4ONRFMsBcBZXMVfs2LTNREDIVOePsWvZT1FNcoVe21PXIuwHct6/mg
	 CqL02Czs+TXmVxJ/w7By6MwdKLZHjKdMzf04XcRZHACPe6ZwNoTTiz4lpd+nv6McgWw==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797297739;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CvEYSMGIeXE6vHx/QoiMgUTptyV7zAwVtxgXk5LdncU=;
	b=c+k24XODoJ6yr2fPZeawBAwbKJ7FJ2NfUTVSEeXnezGH8aerk2O1Tz1jxffEOY9t7uvu
	 +X0Sn/2CQX0QRNXjYfZVDrgvHVcWNQJkZcfdPwDsvJ4gNt5ISeVh2G94b6eafpk/tBFWL
	 QPpIF4YkT71hZT2MOZJzTYVh9qcIWiXjaR2aczrY9mOjSo4HI+BPFuT12W9b5bBqE98rq
	 3AV+ZpmYLs+jh6uaeCrVga5GZ92XAz1hn3OhFba0PM9yQ+k9mxDwMZa79dCbbW7C+bMz+
	 sKY6rwOzbV4DIiP9mg9z3I5ZfZBEHfnET+ibKReSXn4ICuY+ip2P0AE4jvVyU6PJ6GQ==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256
 header.s=selector1 header.b=gp9nO9SG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.13
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11012013.outbound.protection.outlook.com [40.107.75.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1ED32F802BE
	for <alsa-devel@alsa-project.org>; Tue, 15 Dec 2026 02:22:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1ED32F802BE
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256
 header.s=selector1 header.b=gp9nO9SG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p40QK2jPpUa3lq9Y1GDd1xjFwepDJFPIYO5R4mryUTLeiktktWzkHKpdOZTVZd+9yMnp3c0uu4E4xdPsOQb8weE7942vBnmMcdPuNk2GXQklDTV15bYYIGuBkcbY0cjh8XvyCtFqkjGi752OrF87FP8Ba88oNN2Khotr+P2ZKqBsIJ3ixByRGBxxQCA1LOV6sJMoBK3/6fC3SkvFGbzpAHG1cT9nx/IzlpD1TGpRdMM7lu32n56YpkDNKDEG5vW76jY2BTkOrfh3RZwRsHbAPPUJD/jwW7vojRtETq+6R9XOXHybRrW3B2OnNM1ydlLHgqofJqCplL/NHArtGUjpww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kJKmhDK3uBW0s4KiIxS+vLT9dFz2V9Z4WvKLPl7A2ow=;
 b=BiO363CCkHMjZVKyhEmAqoeGjiodV78I+vR5Fv6V2x9Cu0HxDdy8+7PugyHepacbxJ2Y3ihF/YY15N4AAHn4GFN/h/HMe/5tGc9xWkB591sloWMHvTbVHds4gzSeiZrWeHusQY/4qdALRlLrTKENnv1q6xDx7K3Ube3vZ92rej0e26wmsammAux52IjegUcBJ6bhie7ouu5bRY6thfZq6CB2nVI7i87UcS5eFzb3c57A1TVJyUIki2KmkgiU0xZvBqxKIMzaRm3e+fW4LXx6ihmeXIblo8v83uJBDoFRGBhVc4+i2DRgsTZl6NyQmuWcy9OaiuDBuDRkRaBZtjr6NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 211.75.126.7) smtp.rcpttodomain=kernel.org smtp.mailfrom=nuvoton.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=nuvoton.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kJKmhDK3uBW0s4KiIxS+vLT9dFz2V9Z4WvKLPl7A2ow=;
 b=gp9nO9SGZjWVmqvQgY6/0FZv6zo7HPUCEDo11guTMcQkOh+DlNQI8qseCfVj9krZFEv3LRui59KFdc38rFg6ALKjQmNgHis0IKJ9G4D3K6jeYhVpwZkrRq+ytsfUB1wQYEXYf4OTGnbXXU4bcKeMBxpHZvSwA+QLqWUcRgp4yEXyDPwTHIxUcaPlVtw+iy59KxJjWg0OOttNR7Yzb+dLSQy3JT04DPT4FgQWJIA4wlTkEmLahVpUjOEnHd9tby1a9Oxj2nqHCLa2EvLgbb6Bvc/cSAa/ZZ0ZbJOH/LHNPzsLpkwux4V8tanliCfFr5VwNeH3z4icajkSpbYtw4UJCA==
Received: from SI3PR02CA0009.apcprd02.prod.outlook.com (2603:1096:4:295::14)
 by JH0PR03MB8169.apcprd03.prod.outlook.com (2603:1096:990:3c::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 01:22:05 +0000
Received: from OSA0EPF000000CC.apcprd02.prod.outlook.com
 (2603:1096:4:295:cafe::7e) by SI3PR02CA0009.outlook.office365.com
 (2603:1096:4:295::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:22:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 211.75.126.7) smtp.mailfrom=nuvoton.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nuvoton.com;
Received-SPF: Pass (protection.outlook.com: domain of nuvoton.com designates
 211.75.126.7 as permitted sender) receiver=protection.outlook.com;
 client-ip=211.75.126.7; helo=NTHCCAS01.nuvoton.com; pr=C
Received: from NTHCCAS01.nuvoton.com (211.75.126.7) by
 OSA0EPF000000CC.mail.protection.outlook.com (10.167.240.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:22:05 +0000
Received: from NTHCCAS01.nuvoton.com (10.1.8.28) by NTHCCAS01.nuvoton.com
 (10.1.8.28) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: [PATCH 1/2] ASoC: nau8310: Propagate error code from
 nau8310_clock_config()
Date: Tue, 15 Dec 2026 09:21:56 +0800
Message-ID: <20261215012157.3453280-2-YLCHANG2@nuvoton.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
References: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NotSetDelaration: True
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CC:EE_|JH0PR03MB8169:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f94cc33-03bb-4284-e4f5-08df5a49d475
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 
	fx3Z3+ZfzO5t+DEZ3mRxAzVOp1wxtlb439ntv46Gh3/BtpTxl6KSfuZPbZW0lgeCy/nh7QXA4RooiyFlB8U+QMmKMIZcXam51OSQtYhBju9BMFbAQIcNvWEEuhci3iEoxKkqHr4Im7wuskxIhE/wcUHkgirKMHKkdvcA/XPehsRBQHxSRHBA5Wfd+oGiOoJvDyto3lx0D4hRZO/ZWEhOl/vYLJCFpCglqEK7I0jUJXDYohmHjVIoBDYxciojZ6RgD59OcZX15nuz4aq9L2vD8x2ijeZb6ukdwhHVzt22V1kdiUfuy9y1QX/2N3/F5cgWuHbkpNMgO9QYloHjwfyFSqPeLgD4J1cvF4npFg+aF8PslpGnx2RDIuUgNOxKsGwRLgYaB2d5rWNPBeDpVQHYw2dmchwO3SBUSFoVE1nYz6NfHkvIf9Kfh9hqh/Dxl7crz+I17dzKKXxFGCriJdQZIsw/UY/+h4P9HhuA48cXMjeFdYqWPqXgMaH7nMVjZG5o7Vv0pbmwe25qS2QC8aEwIdT+1r+cvJ5byf38cIH1ca/j7tP34oypgONgeWrrE98IWn2dZ9clEVaj5ygN3pKzPhGNH6JGcwjcY2jewOxfdHf8B+GqYXfcGp9IocdnQ0BsKYIgBM08SowYKchQvpqXHRHpeHzNN5mzrLYuLnXYidF4BNckMTg27IA7IOI56CDihcZqV4nDZFYDL4euqah/qQ==
X-Forefront-Antispam-Report: 
	CIP:211.75.126.7;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:NTHCCAS01.nuvoton.com;PTR:211-75-126-7.hinet-ip.hinet.net;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	CsloISPsCzN5PshysVoLqo6cHGQpkXAR/ROv2wzTmc9RqwpeFAlCi//UW4BWg8UDhygIzsoVxdTzX+RoaYckt9ZDtPwUU5dLD8k9Vei7pBwRndFyaaaQDNA6Vr9GoOaxJ5raMmWZDkNFiPZ4nMTqyvirO/xmL45bTwjw5nylH842MHSx1HuY9QD1ATzLesI0CxppTlHiJvgC8f3PWPO/OCe2LLXqLX2CYcWpGoierFYaJtR8IyHntIoKD/yuafnilSs2ePp83Z0au5DkIiKrk+ms4Gy31SeV4EfshA226CAaybPBFdfUMOzLMdOw8cByTfUFwz6Qz+OaeoEYZ7+7ngAXyE0bHQTDDAOv72WS6vykDhPce5XBy3BsSNO9fARc7jDLdq/GeSw6PaUnIZR6Vv2eZV6USOBpz/Fg6UBH7MT4JP/8T/LFyUakecpuB/Zd
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:22:05.2478
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 6f94cc33-03bb-4284-e4f5-08df5a49d475
X-MS-Exchange-CrossTenant-Id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=a3f24931-d403-4b4a-94f1-7d83ac638e07;Ip=[211.75.126.7];Helo=[NTHCCAS01.nuvoton.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	OSA0EPF000000CC.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB8169
Message-ID-Hash: DT37QDMMAU2GE4B74UMFNLSEE2FOSLZC
X-Message-ID-Hash: DT37QDMMAU2GE4B74UMFNLSEE2FOSLZC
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DT37QDMMAU2GE4B74UMFNLSEE2FOSLZC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Return the error code from nau8310_clock_config() directly in
nau8310_hw_params() instead of overwriting it with -EINVAL.

Signed-off-by: Neo Chang <YLCHANG2@nuvoton.com>
---
 sound/soc/codecs/nau8310.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index 712e86ca5f29..acea39717fd6 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -1063,7 +1063,7 @@ static int nau8310_hw_params(struct snd_pcm_substream *substream,
 	}
 	ret = nau8310_clock_config(nau8310, fs, nau8310->mclk);
 	if (ret)
-		return -EINVAL;
+		return ret;
 
 	switch (params_width(params)) {
 	case 16:
-- 
2.25.1

