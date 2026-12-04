Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2681F606A332
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ZWuftsir;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7YkP6XA
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 76A9A603BB;
	Fri,  4 Dec 2026 20:44:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 76A9A603BB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413505;
	bh=NYkMObcPB6OvS4rYhM/zTfV4PWZqDx0dVGuDV0KJdKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ZWuftsirk+iCWMANDnYFJU7vtHg6AZaMvO7+oiueJOyk2U8zHXMIBtXVaeYmB+n/C
	 0gJ3B9fwLIm70iUbmCvVzQHoGURFWBzyqpqISlkU0EoltMuEmsMpfPYqTKoGOmLIhc
	 xI7Afgd3SnnIwM7zDqb5DAJRhRSmEQR1KAt8/rmU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C5450F80CB6; Fri,  4 Dec 2026 20:41:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 151D1F80CBF;
	Fri,  4 Dec 2026 20:41:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 179F4F80587; Fri,  4 Dec 2026 12:31:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383903;
	b=Ehj01AmFYRzNTAYCTW3UAEFyd8rvoj54QImhOjddYi4bUW1BgZgjQkZScFRKi8iXi5vR
	 EMn6w77jjVDX8ipe3TQUAwIhwF5hOrxWnDu+0nAdYgLLOn26cM4FJLuQZdn8LWTGFWTy+
	 /HFI9PY2qOnCgKImZZksg39z2B+GMqAsj0anfkQPXkcOoE1stPFkchJHdRVAhi+FtFWzk
	 dRtTCjk7eRrxELAasHbVXcifS/L9W1//+N36K0pUZaFDlZL2QSQb0I6eFpCTDUUumlQgq
	 UsfuMdLrJHZ0qqvdnUC0iWxjXV8/s4tldxEGC+gGwkM9zSQjJ59UU8Tkl/s0MjNFLKA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383903;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=NYkMObcPB6OvS4rYhM/zTfV4PWZqDx0dVGuDV0KJdKg=;
	b=PSzJgpKpXvxlArlsqoYwpq705cmiDESBAV+0caQM3yh7nLfdo3LJhIo9Zww9Wkeo2rKW
	 +/t0FwnwqL67N+TqZkRWH7wZdkN8af3ZVsuAy+ZPwqzXoV7/6bb0NYLQlantPmhm6+jgG
	 YRLqE0DyrMOBbrOJmZMsCscWlwvWjvjKqAT9+YJdvAFXK+hV7GG5aRZEbqS2884aweokD
	 tq8Im9GCK1DAhsRsNL0w67l4Rzi/LmcBaugnu8kY0pMCBnRuKkcreIxbUOfDINNxuhocs
	 r7bXupnLtxOxNSxdakoxsm6q53CVvq+wNYLoJmYwbD6Y3Mm6poqeV3Aal52IL7OJ5nQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=K7YkP6XA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C0D20F805F0
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C0D20F805F0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=K7YkP6XA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIcKn241204
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=Nu0GKkrGg1l7NzbI2RjRJ1HPhUn
	E875yHzOzkBuwyb9smTKUZ4P75yJkAxoH7kMpPWdgnQuIMyYeOsyaifzKE383bG2
	Jhq9E/4OdQRrewwbg4tBf+EXxr0595IVFMN9eZiVupBj/ZFMhFagldDAMctdDjTn
	s3xjBLjxf+J+0SsV/2w6PRwhY1jVnRyYD2D23b4rhT47ESphlm82Lt8LSo++zKts
	LszysNVCBwrCgHteD64gcb5FEwfiyN/erP/OoQXu221Kkz/hytG8Jy9/9GSg5aun
	onelrMx6qMj+/bUxdfKqwPnpasLDSdvpDDZre5wvmVfqEweLuahfJ33mI3g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w949w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844e383so129110785a.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383899; x=1796988699;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=K7YkP6XA2SIqUPhi1OGWUIWMOhWNMXX3p/etWIy3FE2ieS1OZAp0HHdc9sJNNGNMG1
         MHD+4SYNAfAooxSqpAG1C0GA5L70+cIxGhp7v8UyLOfW7RetNn+St7b+UvAlMPuqrHDF
         dd6u2yWBLqUV6e7OAs28bBwuAxxWPI1pmK6ZQRzZxQYzz21f0MIF8kSt/ouSrM1u/uCQ
         NSWpR8vJxAHT4Yl41Dz0V0FiIMrfS8limtYSmTRxCMbOIDhU8oDGnLWISz40dlAvc/qh
         PuCMDGtB2wijqci85+s1ci0w1pdDNu0Z4LXKFOohwIF399G2ClKvt14IUlPuWNn2TdZe
         bu3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383899; x=1796988699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=p13R7boOe6TiNoP/RS85hlA4JhbiKaP/UCEJaBmpZ52mMgettOVMwa9FRqCEIMkx4x
         yxIeHhARUWeUef2fLX27Wz+bixwHAo+bTdrPi2fV5DPDeF5TiVdBXQruMmRiwTvSiGQO
         QJCt7F9PrLarpqjp8oFh2qPy3hb+OeVK7zRxn2915a3oT60TLRGqh+xT5BWQxtpPkUk0
         88wwoRyzjPuk3HpIVeRKoluYIFvrjRECRFyzcbkncQAtgN1/dNpWoOvUQoT3ak+DWBti
         t2lVQhoMzZHCd4Ax4Stw1q0onKSfWppZ81GHSJ614ZTIBIV3Ca8IRIsO2nYg2ZPv2MHZ
         DsZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGw5BfNiJEvcKNioyk53dRjJid60Q1dlYrIAiH02z2nfLzRUymXKjgSPwjMfqT/C+nNQ1HiApvBvHn7@alsa-project.org
X-Gm-Message-State: APuU4Z/iprLuiUPK/nbu6564IVl0vVa2HhUFpTvhvkF+6rVt3ebcmwVE
	wjZ7f+giVE/pw9Xj2v45y/1v6DtfRBVMj/Pa4ThCBvOic4pP8aAi6ceG/oGZ63KQTtqj1MdsXlJ
	oeIGs3MTjBHw/Q5ZI2XFo9RuVis8Jj8gdnVDi8XyG1Jv6DBFKusACDUisEhnPhWQ9rg==
X-Gm-Gg: AZFdTZcG5jWc27l0moUlmg9JUnFni2gge/J/S4Mk1cWAPsB/b0Ev/ErPpzoDRB7SwtU
	cprcb0HB5DnR+OcT6L1/0z2l3LAJ/svsGNFNLvdTSdeiPmnQ+qtE5G0DMyzzqmpFwZqLwfLmZY6
	Pk4klqmN9lNJZhKtI4eH5iu3Utsz6Fvc6vHcsYdhsCi/IZ1YoiMWd/xM9ft1H9ZxwYtcFheFz+T
	Bwx5rZQn0PBTTaoIZ0gOFIpO2oyElq+1a95fV+5jwivxI+JN1aDtTVbQsERv7qjnUgLhSSIil5u
	sD2UXXzpaw0M3RTkarw7nJuKj0e5Uh+XmuG/flGwySVfAeMOAMNN6myyodyPa6okVidR7ZWeBi6
	YuNqix0DZj8eFDXX8EVjEMlD+hl6y3vd9rSXlmgtvDjeVTO/6eGSp1fdISbqws7+m
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id
 af79cd13be357-94a82e05a38mr224973085a.69.1796383899425;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id
 af79cd13be357-94a82e05a38mr224969385a.69.1796383898986;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Fri,  4 Dec 2026 11:30:47 +0000
Message-ID: <20261204113101.1141644-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX31lIMANsEVEx
 acPYaBfBYD9tYFLWInctV6p1BRWtbOlgzbJt4i/midYwYhVZbmq8osEgBHvDPkEqCA+hHgF+IR1
 z3WbNPATXU9Oyq+41u+7hYRzcpQ3bK+29pOa4j0uQ9GD77E7WIhD+0E7fqCk/4JhuE75bb3Gczr
 PmioqGSdZ59OkaNXnMJm7IlJdYhflFgKB6RWV7qFf/5ZJfSCgKWvbIdowPqJ7mD1ibkuTptZGyR
 lrzWYu0IK8C7/HNwF79rITcpIxf5Prrclf9h4GRH58Trf4expqh+gNaa9lPdUwMUvGqJcJCsgs8
 pizQNDTxTHoqqgppNot94jNEXlfZw5QlKutB8z0D7NDX42JJJCfr4+pSyTftqzx5vUFQKQbWoWd
 snaGfOd1vEDWK33ldc2hRB3PIoXkjQkEzmqbzNTXXWKS5T+2MWUfR8Xihn9ldsWzFzOZo0rBbpQ
 Z7sOBMEf3Z5FUZlw0kw==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a49c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2dZF7ij3EmD7
 jFP3XungGzZsKymGgwdceOGTecWPJM+/xLUik+/YKwcQrGJiqt1MEqWUlm6lSzUodycEswYUn12
 f9Qz3kApuzLqSa6iirhDXRXu7+ArDD4=
X-Proofpoint-GUID: h4YgrYO1J1t681ixggZqT1Jr8wTx2HsL
X-Proofpoint-ORIG-GUID: h4YgrYO1J1t681ixggZqT1Jr8wTx2HsL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: I2HY4CHGT2VK3WVRQRGKIOK3GMXEXEYE
X-Message-ID-Hash: I2HY4CHGT2VK3WVRQRGKIOK3GMXEXEYE
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:18 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/I2HY4CHGT2VK3WVRQRGKIOK3GMXEXEYE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

