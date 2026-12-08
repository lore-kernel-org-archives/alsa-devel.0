Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F907606A32F
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Me1KNSn/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jbFXcy/7
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9A7D06020A;
	Wed,  9 Dec 2026 17:57:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9A7D06020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835446;
	bh=fUEQps1QO2jNlqi+dNfxAKn9D5dqVYwjKN6a0RcshBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Me1KNSn/Pg/Pvn1pO01E+9dg7VgzTAfYv2xBvuIqJrgjEKfbW1wOcJB8Km3EDdtdG
	 9nHSkmVPlWYbDlpQZfrMMz1a9drG3S7Qm1YHP2A8KbwcXV1ZyWoTzQ21ywAOloJDYd
	 U3umTotKr+np6cD9wOUX2xDT7PIpJq9/0I8e5wIc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 05642F806A9; Wed,  9 Dec 2026 17:55:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4EF85F806B5;
	Wed,  9 Dec 2026 17:55:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C87C4F80544; Tue,  8 Dec 2026 14:46:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796737560;
	b=o+7PQSgZnRS2ypjxPyWVcxIKEjBwxarhgnnaoyP/PvwOz1WmR0THKh16o/K5LWF4etxo
	 wuBGC340oZF36Jbgi5c1XegbKhY3jNYLxXY/vS+ioBymSsVjSNcHZLIGkVMgJhU5dcfnA
	 Szb9JmU2wAximkO2pnVDV+p+snxBw4bi1AR3KXW0hGw1WIJ+azZMid/82q6/yANmh61pS
	 gmefBVR5fG0Fzky/sUsqdhF8+sGw5wN2Grak4VnsuGQgCyd4XNOgvdy40eyPTECww+5Vm
	 KJCmh2wxgn9DvvvdqvmzsY+bTjblqlHKAJj59HUmdSePIeD7o76Gteo0zOzO7rX2Fiw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796737560;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=fUEQps1QO2jNlqi+dNfxAKn9D5dqVYwjKN6a0RcshBc=;
	b=dB0+vvgBx+tY9Ppwk0TMT5EEg5jkhTbBajVZ5KalEk5cTWVIzN779KOkKU39KpVnlpC9
	 kyDYhee6krmpN1LWZDxMhw4jEog1r/kiF6q3m5mta6K9hdW1F3FTDksyMo4leOHLk8Cv0
	 ERdxjpPEisnSTj+dQ1c1/dmjiGMjqkZwjebL6s1YWVWi6gJIB4+bDxx2n7d7pjCTh+esr
	 NkTLwQN+/qElHItLNpS07BQTsqya/w6kmB+LAbEo6gWUoXHta4Xo7/jGoDKzzo+Ty53K2
	 5X0ki3bjBIks9UlIRwRcR7uxHXfIm5GRoj152KYffYMRDXtHXDW7FP4ivc5aU20PC8w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="jbFXcy/7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2EDB4F8051F
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 14:45:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2EDB4F8051F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jbFXcy/7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8DBDhl1766293
	for <alsa-devel@alsa-project.org>; Tue, 8 Dec 2026 13:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=12GevGeO+uz
	Fxj4ySEyZqq9SXoPOxThF408poVwifvs=; b=jxNKEIeVLZawGUcMh1l7PfsdsSL
	Z93oa7FvnMncB/KtNArR2O3SeTDyJj9o9x+3RCmcMPuIsHYmaL8gIDqRZZXLWJmu
	n+zd6ihF3sB9mJk33MOxHwggwFR3ZDeur+VYOPKADxCZ+WiwVS0tsPcOJeDzXuAx
	tGx3xnygDvlaCg5w7wNQbCJblCU4Rfo8l+5PexwUDtNYAH53aMBwwM0ko97JiDS6
	7YNbRYotlmBid+qMHAXk/PaZwdZ+FJ3LHIIk/PPY75YjXdeEUt6YxPHx+Gd4dlBI
	2xasQHBUJYMhxUfF/n4wljJf5IFDdWDEWO9KQI9jFbruMeC/PIKP9JvdIzA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fk4gy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 08 Dec 2026 13:45:56 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844e383so759221685a.1
        for <alsa-devel@alsa-project.org>;
 Tue, 08 Dec 2026 05:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737555; x=1797342355;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
        b=jbFXcy/7fOnShAjx5Zujc8rj85u4UdDp2yaIZTHgO3W1/IZ+1L+vXCjFPMYgKHrhNH
         ji7RAijKAmCfCcBnhdx7jUOva9cdUgqs8Htg/OanL+q0hEty+j+ovLlZW5dPkS0M9TPK
         tgrpBJRF1ecgZ/ZJwRdJhTiUKS7Y6s0pWNn1EICz714Po+07hzXeeo3wBrdFlEoEzYKW
         /onfqJ/7elg9SVxb4gsFW0cwgY4sOwj+kkt+B3gFcHQBtu5S9obrtIjvYbLPB73o3h/o
         NBLl5zZOJy0BM6lqZs4G9KDs1Nl+BnA9PGG1AWkAsZvZvJVgtPpqJJVSvhPn+46VQBEF
         DSMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737555; x=1797342355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
        b=zb/1IMFw0OzAvml4ey3SvWKAySnGhyK2sjsfrnwHiIIXPP0FN9sEt75jNixBrhiXEq
         7AzaeRerGNOSK5zZXeAXQUIjGSw+glAsbisIibypaIzMOT8Ki9hxmkNCEVo9nS7tGCxn
         tSZnefe9s+RgxYQgU+FWMo+o3nJGanNGS7nCcZN1j41RBISR9SHtfJqzb+ghrHr+IsgO
         IN1sZPuzmX6424E93rcHX/cfOs07p+CP8OAk4YNENNS3Xqq6d9D4akGesUdCJd49lmQn
         35D5ohHJaL0bUcLPSmt5IoOxf+j5WEOcHNrkvu62RObz0aUi5h0tzNRIiTQ07uZebC6D
         P6tA==
X-Forwarded-Encrypted: i=1;
 AL+hErHF66j224GU/iP1Fk0Y0V1X6lnA3vrFw195yjYB1jtBaDolH0NP4K/u5sDRU9Qs0wQ0gxo7pxbERO7E@alsa-project.org
X-Gm-Message-State: APuU4Z+L4sEIJ4QN8h/A0o8lM0fUevRjJYMmuNXc7aAMxraj4qToPTVC
	F2jwtdIc2gGQPLbaxT8CqDWdzQK9we8aIS9hPCFn1RCyEocmG3lQe8yxhw55/RIYjhH1EcV5sQ+
	ZLouKDph1IyN0nfkj2iMcSVauZ7gNyr8jOb7GI0+QD1t4p05PaasrLFt/aeI6KsZXSA==
X-Gm-Gg: AZFdTZdx7hkFLt2JCFR85/Fz+stAZReCrYPtXvKwd/FNNvx/BOtm7DIS0ej2b+TQOi9
	7MKGIOLUw/nIue85p95/LxNi17ZWiBBNlfCz7HA+wVXK9QRQae1Uza/YlnSQjuIn5FAmkuGmBH9
	5DcIhWMuPZ4a6OIShcLV7TuSs3eYRgsJFigDNFAmnFT6n+1HDxl81D2a1KifwK3DEDBLeUlKdsA
	zw8IKL3zxG0RkFXhmuCw55325q2KrPho57xd6XXDbEL3JAhW3b9i8yHQZ1mMdKGggHZ/DHnRbuT
	l416voOmthI8v3mVzgYdK0pfPxzZY/7+qvwegbyW5qmIlcwY7+tZCoQ7+7g3pvK6oHRWIoEtXmF
	dy7iYsOu9Pn4kl52WTsApEEw2pqt7NZfkiPq08s9s8CfLoOOokqOPWRw4RwraDKH9
X-Received: by 2002:a05:620a:4386:b0:93e:5dcb:eb9b with SMTP id
 af79cd13be357-94a827e31dcmr1903976485a.42.1796737555209;
        Tue, 08 Dec 2026 05:45:55 -0800 (PST)
X-Received: by 2002:a05:620a:4386:b0:93e:5dcb:eb9b with SMTP id
 af79cd13be357-94a827e31dcmr1903972985a.42.1796737554733;
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 1/2] ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
Date: Tue,  8 Dec 2026 13:45:42 +0000
Message-ID: <20261208134543.76920-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 7jTZ7lm1EwEi8aoW8s8WHozceH1hvDmg
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b180a14 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=w1d2syhTAAAA:8
 a=EUspDBNiAAAA:8 a=U8yacqSfgN2bcAnmjRgA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX/WZHrHZMPq50
 J9PbTfy0xrEUDzefDCrDLSen9Ri6aJo/+1ox8rKm4VgTyUUKbg9eBbk21Zqwck8gK0wxSKKh/OI
 rChPAZy8B7a4VLt/8lFFZVq36G0rARw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXxUoexJLkl/5+
 bFgoCCrpg0+VorwiXUvkubZbItLINcOhUX26DYD3ovG7E8iIwNQkvwGg4aYtfJuiXeCv0GUuQC5
 QmkyBvVuEPPYgMC+5LpaHaKZHUMmqpZe2bHIifQD/5pvueFuwRmr5AnzT3VmzEEE3sQitXxzZow
 P4o5pVkSiBMwPCyW9xToCcGqxaJbzGK3ryhsYDA7XHPyTq85LbHhgjCtCs9qq4H41jX3qiGYocH
 850lP5BJEGvquIOqyFUk2c2UPLAm+23dRVwSGujJZUGDrg5Sw2VbOynzuxKbf4UDWBEtSIvOu3Z
 ijh/tuRSjm5Sfm3yZ48nr3YVYQJyPJSLtAjdoVMuNUqHuUKjCQUh6qRXbXkCCYiTSTEOwa2K3zT
 2tWwqdWSA4cpztk5yYSHDFDvoy0spwiXta0DEEk1nhdBLK7i/9K4F/zrNgCLyd7LGttAKqk+Yjn
 AH6QYxYhjSxZeq5064A==
X-Proofpoint-ORIG-GUID: 7jTZ7lm1EwEi8aoW8s8WHozceH1hvDmg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: D2PEZNSGQ4EQDI35JINCRZM53OMT35R2
X-Message-ID-Hash: D2PEZNSGQ4EQDI35JINCRZM53OMT35R2
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/D2PEZNSGQ4EQDI35JINCRZM53OMT35R2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Resolve the SDCA terminal type for a DAI and return true for the
spec-defined PDM terminals (SDCA_TERM_TYPE_RAW_PDM_MIC and
SDCA_TERM_TYPE_PDM_RENDER_STREAM).

Used by sdca_class_function to tag PDM streams; expose it so other
SDCA codec drivers can share the check.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/sound/sdca_asoc.h  |  2 ++
 sound/soc/sdca/sdca_asoc.c | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/sound/sdca_asoc.h b/include/sound/sdca_asoc.h
index 26740f69f2be..76f713e29426 100644
--- a/include/sound/sdca_asoc.h
+++ b/include/sound/sdca_asoc.h
@@ -115,4 +115,6 @@ int sdca_asoc_pde_poll_actual_ps(struct regmap *regmap,
 				 int from_ps, int to_ps,
 				 const struct sdca_pde_delay *pde_delays,
 				 int num_delays);
+bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
+			  struct snd_soc_dai *dai);
 #endif // __SDCA_ASOC_H__
diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index bf447d0f34a1..1e69156ed13e 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -1917,3 +1917,26 @@ int sdca_asoc_hw_params(struct device *dev, struct regmap *regmap,
 	return 0;
 }
 EXPORT_SYMBOL_NS(sdca_asoc_hw_params, "SND_SOC_SDCA");
+
+/**
+ * sdca_asoc_dai_is_pdm - True if the DAI is routed to a PDM data-port terminal
+ * @function: Pointer to the Function information.
+ * @dai: Pointer to the ASoC DAI.
+ *
+ * Return: true for SDCA_TERM_TYPE_RAW_PDM_MIC and
+ * SDCA_TERM_TYPE_PDM_RENDER_STREAM, false otherwise.
+ */
+bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
+			  struct snd_soc_dai *dai)
+{
+	struct sdca_entity *entity = &function->entities[dai->id];
+
+	switch (entity->iot.type) {
+	case SDCA_TERM_TYPE_RAW_PDM_MIC:
+	case SDCA_TERM_TYPE_PDM_RENDER_STREAM:
+		return true;
+	default:
+		return false;
+	}
+}
+EXPORT_SYMBOL_NS(sdca_asoc_dai_is_pdm, "SND_SOC_SDCA");
-- 
2.53.0

