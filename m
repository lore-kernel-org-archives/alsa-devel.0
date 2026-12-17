Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F59E606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=tGfCw8fl;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=KXz/WZPQ;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=EuCB4Pfq
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E62A6601F9;
	Thu, 17 Dec 2026 16:07:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E62A6601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797520038;
	bh=lE+UMDFAWqgZTnczDMyqR/BTR2tOncGPl+6lwoo6NzU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=tGfCw8flnaZDxSuX1Zd2a5zEHlhhlftQCAj0Qqng66sv4O3vVOyzb96dqgZJ0dSfC
	 aIuitJPoYggyASAQGbp6DvZxJdS9SKykP7fE19aZxw9Cf+vyEZxZaYUJMszxGlEonr
	 M/why2+vZSu7mO3OODmOhukBBmXYZiUyWxjt4AiA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 44CC1F8061A; Thu, 17 Dec 2026 16:06:45 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E1DCDF8061A;
	Thu, 17 Dec 2026 16:06:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 90939F805A8; Thu, 17 Dec 2026 16:06:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797519998;
	b=rj5zzFQX/cdSmkhMAxcrRc637riQQi75Vo5WWfvj3wkKUBwLLHzKoSA/zh+fT/ypbll3
	 j6mWoSCfpJzhhuSKw4t3m67tiAp9uYd3tGldcrblvRiRHan3Ns8fulP2o3EEpOLU6gMRl
	 t4As8gZwLollWjDbELIS6VGO3Ll16XoBHP4XQ9aeb/0PMJuK/bW+mdvy4ZZxAuW1jRWjI
	 X4wjzsuOx2g8DDCyNLql7ykDjuJ0lI5AHae0qBg5sant+YGy/f1HcR1H7JU+/m5vLFt+9
	 XbEmkE0vRC50nHrvNYlUJSB1DuOCT5SI0H6/ccYmFfoJip0qaZdP0cYMVugAr4YxCDQ==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797519998;
	h=DKIM-Signature:DKIM-Signature:Date:From:To:Subject:Message-ID:
	 MIME-Version;
	bh=lE+UMDFAWqgZTnczDMyqR/BTR2tOncGPl+6lwoo6NzU=;
	b=b2sniTxcgeKVml3U1KkDeOGjsbhsDuHAOgqIITA6aFOcznRVhq1TYE/6nuc9BwYcgkYx
	 5mAT0UbXbakxFIQd+6wFUTepk8jHHXwd8NhQiY7qNn6gfEmNJbS7MV5pt8dsj/+E7/5LF
	 vTG2nVJjzdVZ5ccqfJwgZEahCZiaiOH5SBmZXzGTW3lwM2OEiKN/J9rd3Ww2cpVAicRKK
	 tQnzPFM6jNAvEnvSV9gSuvA16JSyhvUeBrn18yqKkm6kHNMbybVhx952fif/jVGhzoHNv
	 +JNmr50ZQFq7wLNTC0NNv6GZo45XyYUZTuL/7eWbw6Ssnsj2zsfkNbgLcTh2pPBGpIQ==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256
 header.s=PODMain02222019 header.b="KXz/WZPQ";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com
 header.b=EuCB4Pfq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com
 [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6542EF80518
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 16:06:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6542EF80518
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256
 header.s=PODMain02222019 header.b=KXz/WZPQ;
	dkim=pass (1024-bit key,
 unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com
 header.b=EuCB4Pfq
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHF6Tog074129;
	Thu, 17 Dec 2026 09:06:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=SdFb7BkZEjmQpomO4a
	BqV+ryBKsmT9G0br5y5jrVyIM=; b=KXz/WZPQIMJEp/pziD52aoLxjuJ83rb6hc
	MMQCkF/4bP9jxJBcs1UcPGEpoMNAY0RQcoAh/7CLG1u2ZMXRYu7U2OU7HIK7ZP0W
	qAShLtvnTnKsotIoQvxIdegimiLlLN9jujr+to9OqpKnpExCEJYULCxoAsNKHiDU
	bqUGD1Y59kR0e9zJbpJV3HSOgyOvYQKzO8AIXfv/f297KtvMTLhM768U2FgZh1ST
	rtzoNJxmyTDBZj89xTUoiKCYQRCInOlx/Fq5IxZfLYAdSJACOs1NC98CYGr1FR49
	HKdmGhwegT4FXEcF3Sw3MGjmNxzNrHeozSZCQDv/SIwRm+gii5Bw==
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11023087.outbound.protection.outlook.com
 [40.93.196.87])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jmg9sr70x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 09:06:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eAFJ9B7D3/EjPs/SHY5Dc/ESWy7uIASfIaujDNPSWzjX14zvCRs3+whJD5B0K3fI/wyVWiXxVA2cGeIYjUZpUByOS82fevOdXeeTCR/+9rj7myzzXBFVV0yPot2WGFT/NjG+aqsD89EywNS6csMM+kjP4UQJzEaWqRX4AHelfDjIFqZmuKY1gmPdRZ6ewVYttMhqOzvNCtx3dcYZUxcpTGSUpZ1eJOmd6QrnPF6WAETZDhPxGzmRly67TW2Iwv7tAAl6vS7vzFuA6j/3luqVZ3S2FRWMjg2vObm73rGug1oEC4HdmAl6PuMLoovTKnQw7q5R+dF5rSZJneOZvUeGkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SdFb7BkZEjmQpomO4aBqV+ryBKsmT9G0br5y5jrVyIM=;
 b=pzEuBqIUhQEO3iBtBxhSy74Txb60kVBobXXMcWXMWEjQz6gGTb9SyQd7u3xtjcv1cUQrhhwT+9oBfys2omvCDlDiAhcEiUyaEVGIrRXA5XBCtudbIBc/y/P+oWwFX5wGORH3/nOscq2TlgzSRCOENSOpMawkdK1y4Py++bh+4RcJViyHLJofbna5YOdMRDUrGI/FDxF3p+SoVoPkfYuYuYOIxivh7njZXf/57mo1W//NwY7CeuglTJXxDy/Cp6CkUElel1Sa19il9VZ4BJt8CIUIQQdCgkdUwQtUjax2/e5BmYckcBNIbrZqrwV2nKUDBvnPJjtTDCLdEueE8bnmuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=temperror (sender ip
 is 84.19.233.75) smtp.rcpttodomain=alsa-project.org
 smtp.mailfrom=opensource.cirrus.com; dmarc=temperror action=none
 header.from=opensource.cirrus.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SdFb7BkZEjmQpomO4aBqV+ryBKsmT9G0br5y5jrVyIM=;
 b=EuCB4PfqAOMS7BXBMHwcae4DepbrUEKQqRUHBbHEF5RELFsT9MtlJHzUeEMFio1xAP7G9UG84l64RDLX/sIcqO+XxALixnrMn6D4BAQsHOV/9IiTYBjRYogXxHrG3WZ8skhsRnb/s35X7tFQGr15qZrJRaELH9cy7rcmrAIZfHA=
Received: from BN9PR03CA0615.namprd03.prod.outlook.com (2603:10b6:408:106::20)
 by DM4PR19MB5691.namprd19.prod.outlook.com (2603:10b6:8:5e::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Thu, 17 Dec 2026 15:05:57 +0000
Received: from BL4PEPF000003EF.namprd04.prod.outlook.com
 (2603:10b6:408:106:cafe::8f) by BN9PR03CA0615.outlook.office365.com
 (2603:10b6:408:106::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:05:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=temperror
 (sender IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none
 (message not signed) header.d=none;dmarc=temperror action=none
 header.from=opensource.cirrus.com;
Received-SPF: TempError (protection.outlook.com: error in processing during
 lookup of opensource.cirrus.com: DNS Timeout)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BL4PEPF000003EF.mail.protection.outlook.com (10.167.249.11) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 15:05:55 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com
 [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 67B3A406543;
	Thu, 17 Dec 2026 15:05:54 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 53FA9820273;
	Thu, 17 Dec 2026 15:05:54 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:05:53 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: mscardovi95@gmail.com
Cc: alsa-devel@alsa-project.org
Subject: Re: ASoC: Intel: soc-acpi-intel-lnl-match: Lenovo Yoga Slim 7
 14ILL11 (83R0) matches RT711 machine instead of CS42L43 - no speakers
Message-ID: <ayP6US9oi52O6Mqn@opensource.cirrus.com>
References: 
 <CA+BmzhHabT-s1OO=5rew8c0oyw6LOa=MmsNpiKaUGXZy4eqBFg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: 
 <CA+BmzhHabT-s1OO=5rew8c0oyw6LOa=MmsNpiKaUGXZy4eqBFg@mail.gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EF:EE_|DM4PR19MB5691:EE_
X-MS-Office365-Filtering-Correlation-Id: f5d68933-6210-47a8-9422-08df5c4f3fe8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|23010399003|376014|36860700016|82310400026|61400799027|16102099003|18002099003|22082099003|261026121527099003|261009223027099003|10067099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 
	59tIDMwnl08P5I6XCOKiA8a2/fEwZSeYha6lD3wYW6BsSX8zA9p2AiJTAGkEZpqDtJ/oOYoMQPlB6u4+DN/H0VMsrKRxtBUCp3t6ktfKNzY353E4o9epEuk8sfEM661Mt4I9eo9sL6wOFWgAb3sYL3agNdbVRnppdtCeA+Nw+i9BWtnJMTRy9kqJ/qJM9gGMamQUag9m7jvLx7UYGWuML2tZeBEtfj97q+5Jm9XkYIHvxIE2dqdeNr2L9fjcqCmSqfUDKjC/LulPK7B6qPsT9JfrZp5lrFsNX/UaGHSMU2ZsrO06347+h/BFbRfz5vlyEwL3jgt/if2YXMBKqFOHjlWAPrLYUB26PiKXrEsFZi2bZqeG3R4QhnfwBz5oe23yTOBDSqerxDE4OOSxVAfH81NPekGj1WOTPFrEnhaB5vPS4rIzB1t/HbOYq+w7XwFF/zy5m6lyzE9MBXtE9epbUmAj8yuRIB1XVnKTA/bejncFAPUp/WLEFMs63x2MRZJHfhH1NzqKqgTlDH0fgS73EVpQYdN2fh++I/lsU3UnaZ85/81lCABbzELpxiY9hmE1XyaPR/jY8CEJhSdWYknNAALAzrTrQj1IL+ClFxKei9xjVcCfDGxIxzCws4qGZtkW7HaOKjm8tl7KD7d4Ff+r+LNBR+pJ/HEAVnYMJpPah3OiNN1hSp1WH+LvxikB6nP7zsiHdlnSPPM4SlamKfmL/A==
X-Forefront-Antispam-Report: 
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(61400799027)(16102099003)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	2MWKSHxgGqKbEvhK02iyqHM7cGE2r1udpeV8yWGxxNmrWf9M09A+zhZohj0YvMnHsAbJDDZu5xA09U28qJ2CxEtOtUF7HNixPZLJssVh6MeWzLyk/9ZryAx9eh8LWQkSaBwRj44ns9+t85r9EJD9o25ZuBhQicg2mo9ocmgrBp8hsJ25VaBelHD4KXaz6WslLJQwPVIFtyj7QR0dbn9gsX67gpa1QVZBoECIUIxq+4+pOUDmjGvZ93MbyBuaHAl0cMLOitgNYhFfu8zxCGky5DyyY/rmp6VWAhiHxqp0PqMwo0H4Xd9tCX4+e/eJKWh8D2JB8lojkb2qUCb1fgpdLc3rE84VFs71YWSUywUEByL80QJbqyV+YGMvf1K/hWHeCgDtJmhvaJiAb3MH8xC0NppIgU4gc0TesBbXDnSEUu0OJtjQ/iQqqM05P8qypNUL
X-Exchange-RoutingPolicyChecked: 
	hgkpxWmVVx9Lr4j6WE39b/6nD8cf3OcLcdjaybo8Y3YuWjefpM39AUmEukjMMoE05OPM7brX1buIm2f7K2mUde/KbaviBhU4Ekt1Os7971ASu/EJcBR/Yd9I+hbQxf5mI6O++GDPgkhE7I1cJB/zXaNn85gDvhPwE3zA1zFyAzT8V6bGpDLTkzv59QuXmPDuFQr2weGFn16NByqzSM+ZD3nJ7OAf02lqVEz9sq3IC36pAP5lBDPj38BtofrNi/0NRhlB545GyIHuy4G3Qi+3ZAXggYwBO+z7zthbN74U45uiCEBUraUHT9DViMKRENfFT90A0qdSdnoCNTIkqOiOFA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:05:55.2213
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 f5d68933-6210-47a8-9422-08df5c4f3fe8
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: 
 TreatMessagesAsInternal-BL4PEPF000003EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB5691
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX4Hu8kReyDMzP
 enUgMGsEPNf3iqP8CvfYlfP5/sOcyWfuvKFJjKU1dVUABPwx45jejlBv1YcnsjCBCotv4wL45IK
 ZcwTqBNpqEsRpRYjPV+saPxdDG6JHqg=
X-Authority-Analysis: v=2.4 cv=T7UZ3PKQ c=1 sm=1 tr=0 ts=6b23fa75 cx=c_pps
 a=DH6uOP27q4GouF/df79YRQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=qAA4qYtzFA9uYOYdXMwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: elxukqeNtvXO1C-sk3jKZMWKMJ2ZKhHu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX076HT3eokP2y
 ZIn6gsFVKugyZXedS+xd/pbwKd8sDBI/5opwBtI4U3HxSak+06lggwh3Kv41zXXP77FwKWlgqs/
 8+c2RW93Y9tm8gbHncl2VvqICalpA2B2t/f6QZJ2/SmIlc8suD2WujIxBtSf4ciNkX+jQmei0Vv
 veM8IM4X5xSmFsedLAyTvrS7Kgq5wWe7cF4f672lQw1BaIL5zqpvI/2UXGJ0nm2BLuaSMMk0sJ/
 odN53ugwlilh5Ldvt5GCbEufOuZrfjxjgO2Ho9wUceui4+6JMpA82VeeIWZP2aU8ZICAFa85KIk
 OaCm8c3muKa7IMDjzkvoWnLIeNCC1AJ5j+J64YX/yE630Xttq279TDz10CEKtwT+jSnRcSMfgnI
 e5HZfnowMPLcbsYvZKimBJK9C/YpLsimf/0b8UNdi1ON7b/vfs5hkxVFiWrWgAdMzirY5LyAzOM
 TpE+MpPyToZXK+AZqyg==
X-Proofpoint-ORIG-GUID: elxukqeNtvXO1C-sk3jKZMWKMJ2ZKhHu
X-Proofpoint-Spam-Reason: safe
Message-ID-Hash: XNGBLGHA7XOERQBUQAJW5I465HDRVMA5
X-Message-ID-Hash: XNGBLGHA7XOERQBUQAJW5I465HDRVMA5
X-MailFrom: prvs=381126b7bc=ckeepax@opensource.cirrus.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XNGBLGHA7XOERQBUQAJW5I465HDRVMA5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Sun, Dec 13, 2026 at 04:38:15AM -0500, mscardovi95@gmail.com wrote:
> Hi,
> 
> on a Lenovo Yoga Slim 7 14ILL11 (machine type 83R0, board LNVNB161216,
> Lunar Lake, Core Ultra 7 266V) internal speakers do not work on Linux.
> The machine officially ships with a Cirrus Logic CS42L43 codec
> (Lenovo PSREF: "Audio Chip: SoundWire, Cirrus Logic CS42L43 codec",
> 4 speakers with Smart Amplifier), plus two CS35L56 amplifiers on SPI
> (sidecar/bridge configuration, audio fed from the CS42L43).

This should already by fixed by this patch:

 e0cb731652a1bebf962086f17d1b7c9d060cb7d6
 soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7

Although I don't think it has made it to v7.3.8.

Thanks,
Charles
