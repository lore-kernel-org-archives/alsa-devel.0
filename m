Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D154A606A31F
	for <alsa-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vH4CUOCn;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=JQoJ+VIU;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=PBd0JXyt
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 70E75601F9;
	Tue, 29 Dec 2026 19:27:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 70E75601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798568838;
	bh=Mo0TN5MOLL4N+Qxjrtw9lMfPJQv1Amg5qV8fMeiulds=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=vH4CUOCnoeUbeh+sbBH4WdsdNNDAOVsut8aPlTx2q+7gJoxJ7bn11yVlY3Go8f0eK
	 B9rU60OizIksdK7u5of0P881ZAAijrgWNf09zNy3IR7M5MnZxZwLmFWbYflW+wuxX9
	 E4RQWXqHA7xdO+dJcIGSh9SVolcqJA44r5umGDBo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8494EF805FE; Tue, 29 Dec 2026 19:26:45 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 60E1AF80605;
	Tue, 29 Dec 2026 19:26:45 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A07F8F805E4; Tue, 29 Dec 2026 19:26:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1798568795;
	b=haKhw1J787+N6Ms2FqWupx9/qALZNp+4lKs4yMvWF6FgbMVd8jplwlAUulCqYpnX5Sg8
	 MKglD9IsNy7Vd0nuvzm2ttPoyzWppbc2W5znH0fHgz+hD+emE/jx6xgorveSaXbkQ0Ehd
	 4x/63rfNWx0zBSwU4neCT0eSVVWe4EmZDIQSb/D06aV80ugbZ6NGdpNcaaH/h4uaHAgrW
	 TPGdc2hXnhsHYqrph6Jez8K6gOzSghJBhAhiVg7ogWKsg1u+WSjmB1kqXK1b4LNEa7biK
	 fyi9gWO+pLABhsHk6KaaBwnHP2qqfDnPNEvIOFJsJR8OZ17+yLOBz7oeZOz+ehlJB+w==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798568795;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=Mo0TN5MOLL4N+Qxjrtw9lMfPJQv1Amg5qV8fMeiulds=;
	b=jeuXBmriQS2wDvfQhBcHZxc2UBur3H0SJlaG+3x/SG85jsqPTLTBzRivJaRszwm9fJZQ
	 MpHWE2T6k5A3Km8IpP5P9T+jAr/2FI+eS+GjUjb8Cx8XDbje6t5Twvin2quuINThXTyp7
	 3aSDiaNCndWSqktbzZsIZ1TMXx7+wZreT0MZqrMqYa7x72EomDcKrcRu1a0r3wlvISUwK
	 QjUdOScc4CkzLcJwkjHSiRvbqDVQJ0uSVnsZl4zj5p5iT5mQElMZ4rtqv8IpOgJXAcDKQ
	 oW3Dbe+PdQ3sql18W/GN3DvR/adA/VINJyOqY8TZk0lNGdYX0YQzPgNWfPjVPGjVOeQ==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256
 header.s=PODMain02222019 header.b=JQoJ+VIU;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com
 header.b=PBd0JXyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com
 [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 55EDBF8016D
	for <alsa-devel@alsa-project.org>; Tue, 29 Dec 2026 19:26:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 55EDBF8016D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256
 header.s=PODMain02222019 header.b=JQoJ+VIU;
	dkim=pass (1024-bit key,
 unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com
 header.b=PBd0JXyt
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTHN4UO1830087;
	Tue, 29 Dec 2026 12:26:26 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=xenJKXf9g9dNhlUQUmF3dSEVWL3cTUvcsCbnFyn5NpY=; b=
	JQoJ+VIUmpZTB368M9jOTthB2ct4KB8iOKS2UHCfGYDBUQsVngHcpQuKJa2YCLgl
	KnDzYsnoGT3tMcItL4s1dhNnp5dETYXHZPsfeGEOgw/+YE8IUl8kJFLt4OB3EeJF
	yRxrVT23yx7P9LUXGiO67TypPFZ5wRw4CjGDj/Zpk36hMFqtpbUFy2qETbd3QwAW
	yCSAr0oBCP2dDXNvfWphPj5iUhqZ/H2CIyMx239k+5Zx1VnSfSLxciKG1PZWApX/
	Rx3ayNH688TNAccOx9jTx5kAt3iVBkwGUGuQtxB0IysJfdRlB0CThVf9WyIFOOoG
	LKL2owHK4w3btAKR1cEkBw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11021094.outbound.protection.outlook.com
 [40.93.194.94])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jtbvfbtg1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 12:26:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GAMfdB/8BFEDazfvAKegxq8E+otvn4trVz0rfJmwUU3iRo+29BXfDQPOFrLb4q1f0ULDdH71zXHCzc/sz4EPB8KIqqQwc3T9nb9spatCOpNhNk935X5s07tEJ5Bhxd6dsNFKqpo3gqhAyop03jduE11Ogoz+BwRNJ3ZFgkZOr6rFw6NFreCYI3cq0IfPCs/73BnTfWKDRtkvjsJTVSNpvQ2bxTFFhqpeG6pvLATXn0SpQuxU/dqvePDiDdP7tTldEfSZOD0ul21fu8wytBJvJYpNk+RsvzSdn0KRnJUKi9zL7WwoFEhzvvI2D1ZT4+IDVl444nWdFiuhUCPjDH2BQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xenJKXf9g9dNhlUQUmF3dSEVWL3cTUvcsCbnFyn5NpY=;
 b=XOXo7qsqPOs1ZzAzBH1GAGGWGbNkECWXBoA8rpfHfDBL8Kwi/fLzLGPgKZ4qy11+XrBqVS7DxUCas7N/yE+gQb+DQW9Y+wfUOTSBbPt3J1dj1xsTwDs8399FB8XCw71Kouc8qwRoNY1VWErI4ow8fRFcIrL7aquTlsDZo3Tood+VpIHyiLyh+OwSqltjTF/OOhRMdAjUdOBRREXY99orG4LVFnmlxaAfa5oUK+/3KH2ImiPpymfjF42xI5P19KhU3RM5vlH6IvokBGN1OlIFtVAfA84ZdTruLTyJXE1HNDzQiNB8/rOzkqyn72In+tnWhy7cNeFkx9v63K64fyBsFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=163.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xenJKXf9g9dNhlUQUmF3dSEVWL3cTUvcsCbnFyn5NpY=;
 b=PBd0JXytribg01oFnGhKKCsz46fJ1xeItDatEHlIMjKFpm51qDaIngn7FiEKmvhSifgaXDM9mBh0NZbSoef+5cPeFP1O/cBE3dmdoVpSqq9iCmffuD07JqHTk/eKfoL0Vu1InUXPbu5ICA5+ZFJ8F00wSEo96/Y7At4u0TsDh6U=
Received: from BL1PR13CA0211.namprd13.prod.outlook.com (2603:10b6:208:2bf::6)
 by CHBPR19MB599600.namprd19.prod.outlook.com (2603:10b6:610:401::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 18:26:20 +0000
Received: from IA0PEPF00000039.namprd03.prod.outlook.com
 (2603:10b6:208:2bf:cafe::35) by BL1PR13CA0211.outlook.office365.com
 (2603:10b6:208:2bf::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.6 via Frontend Transport; Tue, 29
 Dec 2026 18:26:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 IA0PEPF00000039.mail.protection.outlook.com (10.167.249.70) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7
 via Frontend Transport; Tue, 29 Dec 2026 18:26:20 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com
 [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 2F502406541;
	Tue, 29 Dec 2026 18:26:19 +0000 (UTC)
Received: from [141.131.156.75] (unknown [141.131.156.75])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 5A2AF820273;
	Tue, 29 Dec 2026 18:26:17 +0000 (UTC)
Message-ID: <bc7ea74a-1a0f-4d49-b21f-bbc18ac3ba61@opensource.cirrus.com>
Date: Tue, 29 Dec 2026 12:25:49 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] ASoC: cs35l45: fix boot remap, SYNC and hibernate
 handling
To: River Zhou <riverzhou2000@163.com>, vkoul@kernel.org,
        Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
        srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <river-v2-03-audio-cover-20261228@163.com>
 <20261228161417.2804-1-riverzhou2000@163.com>
Content-Language: en-US
From: "Rhodes, David" <drhodes@opensource.cirrus.com>
In-Reply-To: <20261228161417.2804-1-riverzhou2000@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000039:EE_|CHBPR19MB599600:EE_
X-MS-Office365-Filtering-Correlation-Id: 10a71121-d145-4948-c2b9-08df65d93c39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|82310400026|261223233116899003|376014|7416014|61400799027|36860700016|23010399003|11063799006|4143699003|56012099006|18002099003|22082099003|16102099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003|4076005;
X-Microsoft-Antispam-Message-Info: 
	y+yUDH7VO4U0TEecAaBurAm16ad47i5ccZ1+IjYsQWKXhUmu7kfi+hT4fLCL4FDAISNWWxXv7IjLZg3Gg2RuojNNgMi5GgWOQ/lPQ0f9c0dGCmvca9PpoufLUEutQMcECAREoomv++Yd0RxPtagRn8UOBFR35z1tGpQWhLNkNFB5RhmJapB6qiHoUD47/Hu2Q7hjbGBg0KNW7jeHB0HKCl7QtXHX2PtdQQrz3EdFcnpDP9WWenfJnm8UKpuP3aTxN1i+aB1pcgzsHcrYneIKMBJb3kj2WOFnutX/yIc9kSb06Atm4N9VASHjXoVsIyE2PvWLw9xCzmS9bt8/IBwh9AStHfY3yYA9DBALdMcLd0+8KsuWMfEMCM35F6npkvReAbvfb5WDpSmzqZ5o9OwiKhvzlBpSkMuIHzMNBlkYlpIOjFEBJO84K3Yb4xJQkv+G3mg+AI4PqbKl+6Ftf07IYlnuBjdNgeStau4Q74RfwODup7xnaeN6rhj1/ajGZHscA2IJeGTMeiZbu7eiaSkfpmUEzBV5jJFxdSXiaGHyIpat8DrTFIOTPBmM7DZxWWrjwQh+WzbTUWxrOUyRmOuPnftsUtQTo0BGKH1VFrAoA/ppRgiRq8EN8d1UudIB8y0pczovief3a/1yXsGrwDle1DH7xM5wlp2XCpWIWB6M09D52GGlWDZaXACH/IW1V++t6RjeKTiphggZEsZmz4fM5e5geH0iznchF5vstek4z+L1BLArqiTX/g/LYcbZ0Qnr
X-Forefront-Antispam-Report: 
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(7416014)(61400799027)(36860700016)(23010399003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(16102099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003)(4076005);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	cLEDyyzb1SQUhdXwkWqnapjfafq2L9bU9+AfzX58W1pr4M3uFITzpAFm5e+jWC3aWY5LEcN1h5eIpFTmbWzPAL4rpFJuHfdZKSxiIUzBoFyL1NJSqkygeh/lg6W9hpo1vfXB1X66QSCN5jxVbDgMkEgYvOzXh7QJtuX9FQ6kvGTpLB6ShN9vI67B87CVjaCGkXtxBqLJ1ktf8S6VOS+z7aTGRsdirKH9bjpz5pCPwge3Q0eugk8IouJvimOmyQ1LaFLvikSSxGR7oNRDeeXBE0yuQDwdq1oDKJex1LKkG9SpAgeLdfD3nSeF+aEqeHtPjEj794GqySPOIWJ5zLwIWUIqyQ3rdHvbyvvP2pBs956nQBAwwpuvEW2iMAWA/lBwY0hVt5otRcu9RJttArFWpqIlmJza+as+skabobK8FEvf17SFUzNAmoWeZ+LrRYZc
X-Exchange-RoutingPolicyChecked: 
	BemCck8IR1+hjt4ULiIWfJKTG0l+St2ouxLH66ULZMSyxMrNWwpsZw58n0xmftGUIjBlGd2jA32bQl8160JAwH7XOXz9HDuml+HgTCVH7cXB+X29CXo/3k4xbhcrPy+jLS5gvvnetP6v/Rx7olASYdhRD6GtJeuLjEcAagko12ji1gDZgh/317ccLhwjnDBUYahMc+kIVwWkaeY3V/dOtlkIXkGxPQ004GrcJbraf7v0ibmSPq3jHlsfZSV1AbPzwQsA+pC/IpGHSmw0Z/FwwOjJwOjg7849RvpNh139gdvIBrPGzUlTPrvdbxsG4jGdv9DJzn1XaSd1/mOhDHC2vw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:26:20.0558
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 10a71121-d145-4948-c2b9-08df65d93c39
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: 
 TreatMessagesAsInternal-IA0PEPF00000039.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR19MB599600
X-Authority-Analysis: v=2.4 cv=Y6VtIReN c=1 sm=1 tr=0 ts=6b33fb52 cx=c_pps
 a=IKYxX5W+XLRgvfagleVcPw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=IkRgf0cQTDYgCGIFq-8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: FPVhbVSbibUUk7DgXcM50ZfMxUIXiQzK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MyBTYWx0ZWRfX2YbNstOawAG3
 vWofbvfVrNxsZiSCsMKwV76ObQeTtgNtTvfiebNlEy1YI7LUFq0u8lbnPwcetfI0WfnwqVfdU9m
 ZJMNANCgu0yREsofmzAOzpaxB94Tgr22v3YvsFYIZYoHPS8gCb/pZfV20KdRU9M+pMJgtTYaRUf
 tTBSGQpoLfQJnLdJ4jehB0IkOUqPXYxdQgU11WgvxbcGFQ4CmCr/lhy/tDBkxTTZ7ps1Cjw4rD/
 ZyoIFs38DvOphsncSvEU9qRZXzg19RQw4G2r0Gj7M/8InctROvkSiwHFzbxfFoaWUEncZcVfmOp
 6fwRX8rmb/tqAKPesECS3eTeqQgZcLKNF4HnXDTm4WevcbrZlN9+d+44D6/mJ5DW+Wc77b6ubOe
 wy+k/hfAp52ILrTYE19GKeaUSlQhcKH0G/mHT85aY4dx/rxlhl9Vs2VB2PsvKnhYz84lGCnhZ9T
 KP2DOeiSQyFffJGF3WA==
X-Proofpoint-ORIG-GUID: FPVhbVSbibUUk7DgXcM50ZfMxUIXiQzK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MyBTYWx0ZWRfXw96Bpg0DBmBu
 BlvzU9amM2MWWHrTPz+K9/XmUjhuNxyTO1u9Qa54R3UBqlGJ/e+5WlZ8UOhvX0+5JLQ76HT+hax
 mRqiK+gniVY+wAHdBVRnfvaDUlPwt+E=
X-Proofpoint-Spam-Reason: safe
Message-ID-Hash: VPFNFOBTLTL7WQY6TFDDUALNTA5EEUXS
X-Message-ID-Hash: VPFNFOBTLTL7WQY6TFDDUALNTA5EEUXS
X-MailFrom: prvs=4823adf246=drhodes@opensource.cirrus.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VPFNFOBTLTL7WQY6TFDDUALNTA5EEUXS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/28/26 10:14 AM, River Zhou wrote:
> - flush the wm_adsp download work before the core reset and follow the
>    vendor sequence (core soft reset, then CCM with PM_REMAP set) so the
>    core starts the firmware instead of the ROM

We have some concerns about how the firmware download changes would 
affect other boards and would like to understand what behavior you are 
trying to correct with this patch.

> - add the SYNC Enable switch used by the stock HAL (amp-to-amp SYNC)

SYNC is managed by "cs35l45_sync_controls" now, with a slight different 
in name for the enable control. Is it possible to change the HAL?

> - add the optional "cirrus,firmware-uid" property so the two Y700
>    amplifiers (spk1/spk2) pick their own firmware

OK with this change but prefer to see it without the comments 
referencing Y700. Appears to mirror a change in one of the out-of-tree 
drivers. Ricardo would like to send a patch separately.

> - skip the wm_adsp hibernate path unless the board allows it

Again we are concerned about how this implementation will affect other 
boards. Would like to know more about the behavior you are fixing here.

Thanks,
David
