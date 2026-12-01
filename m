Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0755606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=X4Jj5W4v;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YbMrTkGX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzZzJbxr
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EEC7360710;
	Wed,  2 Dec 2026 12:01:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EEC7360710
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209292;
	bh=NoVAs1kPPupfYCoH6SD//JWa4+9j/fBpJaEc8iU7+go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=X4Jj5W4vBSxJDpzofeCyaURR1kML7/IXSRcQ4LsgoGK0lxQ/wOCNg7rc9Bwg96z/3
	 Br1PEUcxBOdnfVIdKSn9DZGm734IbOG2RCdr9VLmu9te0O29yggGONKRSmK9tIQIoR
	 LnDF0jOGkFA8tF1VCZbIV8Bi7vps0eekmfHsCmo4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D057F89E69; Wed,  2 Dec 2026 11:41:15 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 326F5F89E6A;
	Wed,  2 Dec 2026 11:41:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C632CF805F4; Tue,  1 Dec 2026 13:48:54 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129319;
	b=sWBAVy736ziPKJ/DmHOSuoBBOwbDH8Wn+JF+s8X+y3MTr7mujbmYYkbRjBuZb8+GYVLw
	 j9jpv3mry28uCQg10Bfp4Nx2luGPKVgUZ8Y1iibTNfklgtC0g0FkxlD/V7EcDwbuQyRuY
	 HaCigzC4C9jkOiWFGgxFu6GR/ZTLx9ywjEUWmhDaQEeSuLgveBRdDedWVvRTFtdBVs68n
	 we+ct+UUs+vHKEPxA2Rnd75p1kXs3JjeAx4xS0dOAUykKMh00IW8n1ZQfq9xy/mcJ6V/H
	 pOG6h6DxidaXFQQppGv5Ek+S3A2HwVS9dt8D4+L/IHfMYLGWJAJqm4KQg7PHqt+99QQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129319;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=NoVAs1kPPupfYCoH6SD//JWa4+9j/fBpJaEc8iU7+go=;
	b=BH4sKbCkEKzi9bwY1Yo2+V3VT6Zpc/eZGcm38IeXtL7uaDYNzNXLLDUNXWNd6P8MhyeE
	 th5JkCi4K3bcKeZwZJJiFBmrCTjblD0v5SaLoaDXT4XT0VNinJ5vmdzneqAkAzlgTXNed
	 nGaUo4TgRdh+RmjLv2iVqM0ZLa1nFlTelFXobdUMxq1tkdaldeVkcXM8l+Rrk4yhb5KlQ
	 e6evT8iMeECQslc/fTMw8fuaqFfHRqW5P2AiRyoJT5I3kW3sS1q8AOCfajRBWdb5Lwrjf
	 Ja+6UwpdWNQVpz49tM4fIsLDGqvMPUmHN/8gaAZItzHbRuSiqlGjbgWN3S8hTqDtolQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=YbMrTkGX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=EzZzJbxr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1678EF805F1
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1678EF805F1
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=YbMrTkGX;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=EzZzJbxr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQPv72313349
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UPn/4mbL4iY
	L3naTNGMd2wGwwXbEF8O2JEiDeL3tgds=; b=YbMrTkGXZhHPRxbPy0ap3do9GUa
	S4eeZlG1UqpYc9SIoTxG/qDeASvpoRKsy5RxtquSBdSqrDY7o50eZJBjHzWP1KJu
	0kn/KcFToNrdCTOLa7IUS2KE2tU1s3fFBwfIDqPV9qKFjoGZEez1SiSBCeTpQEqJ
	H2/DquC49xF0Hl3o8CbhmV9VM/mzjH0lOmAKFEryragTvz57c3PwWpKKKs0w4P0f
	vb9MMuhzYiA2SiG9lI+K7LnB2HvlEVq9R8kM2v2aRuL2iPS57Wj0i3RGbR+iVuOa
	DAW3jPuXgV3VZBqKoiCWFgAF2+XkPzj8FlmkT+AXi87IejLxcNKyzf8brSg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94975041698so2514037585a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129315; x=1796734115;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPn/4mbL4iYL3naTNGMd2wGwwXbEF8O2JEiDeL3tgds=;
        b=EzZzJbxrOllCxk9AvtfD7D7rArwJ+4EQ2Wgsd7tMdAttPIuoUKpLEGeKoQsgV7LoiN
         B86+ZzNJX+QcjnF4U/mFrDJ/rKrMw3plf7YNaiyTfCqB/IrlvOprIBUtXVLFiBjmPw2n
         F5aeCXHC1KO+gEvahvQ0FgZqsoBBrQcoVL2xyv4tF6ziQuN4N/umbw7b5jWzdaTXKKjX
         9lTUPlEUl5feJSKpLQ4vCFM2lblLY13IH05SsoSjZg1tb7gJ0GP4VoXCs72N3GIiyki9
         o1T7yvaZUis3wYT4S2LRdz9o8dd7Aj0r1vc4oDPy5g33aOhbvcxknEi7KpFlZwNcM1Ng
         gYzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129315; x=1796734115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPn/4mbL4iYL3naTNGMd2wGwwXbEF8O2JEiDeL3tgds=;
        b=XHyouoQD7gFr83orvDcUjB1dqhYJu7ZkwyP0/E9/Hsk9xdTHQKPeE7YQ6XYgdMtVon
         7MHyGgol6/oOOLp0bdCdE5LPAY7yKj5aYd4fY7r0zh1xxGsX4DhgxaG2JBfsCYuuA7ke
         SDLk/uMkCXrB7yLwL3xZLZq7+P3ayZ7Cjact5fDUDOeRd6V9LmyVZflBoe+/I1iCVnuO
         QYlMwUVfEVY4LjxLZ7HRPtjxBxWRMRYopQvOgHQ1uaFVkvkc6t4bHf/S5Fg1gaSa8wgI
         Wf+riJR+FnRuwHB3GFdnRXET6dGu9Qv7nvImGfgx0tAzENXYC5YlM4wjviuJJghbrdAV
         /HBA==
X-Forwarded-Encrypted: i=1;
 AL+hErGu+b+B6n1pu30MRphOMex046lg8/IS8o/Xe8fWju7iIsfpkbn8SsjLu3UD3S+czM5elBe5jE4Rm3XJ@alsa-project.org
X-Gm-Message-State: APuU4Z9/qa4+421hcJ5gXehaHSGcHHSNDWnbN1jbIHVdQdTjou9H3zxi
	yQXXKpZMpzRT+MTw+3vp3t6E36ks8gJ1ruJsEAPZ+0S2x8IxiT6x+r+XJKJJEsY1Uf7j/h0+1If
	2VbcPybvKqqc0RE/pOTf2UpyglS0mkc2uJIdRAsRBabwXyvhdtnmqG6Xcg5n2Q7ShaQ==
X-Gm-Gg: AZFdTZd7SDfHjv37SvSrjFMWS1OGqFCzmB+oiGEoX0awvczzGQjJYE/ZS0TJxjL6o27
	akL5nhbslJ/tLbypZlNEQ/6DlMKRWOw2AMa3OWN2p4Fg9aofuIMBn0HYvHSys3KxPMlTPXV9ZBp
	r+e2A5yiYPe4WFwCQOitmHXo8FUXVXeVCqv7KeP4xfi73kEO8jV6xCcRxcv7mnFk7dxrbGu58wd
	E1ABH1cpvmzgHEWoQNh/s1fQ4wkoJFA3QgenMKXlSH/1mrLjb9iTTS2cbNimKcRr2Tz4PMsc67w
	KrkUEHtwopU5H7y+sWM17mCsiZkY/26P/vzFmsURRUdcxH6thhL7YlRynHUipjG8P7/4ZCgyhmJ
	Sbjsxy4/q7VqijAU0wT62c8gjzPmtiVFDLacI3BmEybhLTKcZ0I14j/98gciTmVrC
X-Received: by 2002:a05:620a:838e:b0:949:2fca:4a82 with SMTP id
 af79cd13be357-949b3618329mr6397682185a.32.1796129314801;
        Tue, 01 Dec 2026 04:48:34 -0800 (PST)
X-Received: by 2002:a05:620a:838e:b0:949:2fca:4a82 with SMTP id
 af79cd13be357-949b3618329mr6397678285a.32.1796129314284;
        Tue, 01 Dec 2026 04:48:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:33 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 19/24] ASoC: qcom: audioreach: add speaker protection
 calibration state control
Date: Tue,  1 Dec 2026 12:47:48 +0000
Message-ID: <20261201124753.196748-20-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3MYfYHoUK9H4
 i4SVfExADDq9Jer1Jlmmv5JweudYM4+LEaqObrWEM4SPzEkSmSKvitLaqjOHRmyBFvxzG6gd8eD
 W4qlpXJehs0mgDKg7H3RCneQ+uHFaaE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1KHMsBDC3UOt
 ULalv5r726FIlYq+1v+olwO4/kKyf4+4N8hxbncZxlY8z2/OG2/onv6CYQnwGJ23nY795fLnQ2V
 4lRB0dy6KBtH8kOx94+THdInl7kBsbpNP/ULmQGp8EfGbXL8qvvV9oUZGEX95GWbfMtJfi6WxDx
 ADd67GDaODV0iUqr+iY003F3HII3FU7NbtYxWxXC49++c/VMjq/40WV0Kyz57accofGJF8KCLky
 v0AoKO+gKQqNioBpWcedKVVOwLYF7C4+6HaOaF/fuzwvxmozbn07CYxMF0csUUWlztD5nTVF4E/
 DV2dOnHANNcy3QlrHN0Bvglh1bigS4HwKGWbruIf2jGw2w/yPIZuR5QygnyHdpn/LCgYqO8OIWA
 N7cobnXCwPZn/uqtHxEtt8WG20bVxkiqQJccIVc0XrvKDcl01OyoYJIX87xvT1Ekk5e3fPSbZCN
 aUHL9//9K0DZquzsjZg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec224 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=w_sgUqFDBmVKUPfu87UA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: eFQ-h9F6NcupJkUSgKZf53po7ALcqkKm
X-Proofpoint-GUID: eFQ-h9F6NcupJkUSgKZf53po7ALcqkKm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: VSNOAG52F7KOQMKBFF7SESBW26QZG2DA
X-Message-ID-Hash: VSNOAG52F7KOQMKBFF7SESBW26QZG2DA
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:59 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VSNOAG52F7KOQMKBFF7SESBW26QZG2DA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 60 +++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 +++++++-
 sound/soc/qcom/qdsp6/topology.c   | 63 +++++++++++++++++++++++++++++++
 4 files changed, 139 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 3974191f9c53..cf30c18fa25f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -23,6 +23,7 @@ enum sp_vi_cali_state {
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
 	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
 	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
 };
 
 struct sp_vi_r0_result {
@@ -32,6 +33,8 @@ struct sp_vi_r0_result {
 	u32 num_ch;
 	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
 	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	/* Last calibration state per speaker (enum vi_calibration_state) */
+	u32 last_state[MAX_SP_VI_SPEAKERS];
 };
 
 static struct sp_vi_r0_result sp_vi_r0;
@@ -1632,6 +1635,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 }
 EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
 
+/* Latest calibration state per speaker, 0 before any event */
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	count = min(count, MAX_SP_VI_SPEAKERS);
+	for (i = 0; i < count; i++)
+		vals[i] = sp_vi_r0.last_state[i];
+
+	return count;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1718,6 +1736,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 	for (i = 0; i < num_ch; i++) {
 		u32 state = cali->cali_param[i].state;
 
+		sp_vi_r0.last_state[i] = state;
+
 		if (sp_vi_cali_state_is_failure(state))
 			success = false;
 		else if (!sp_vi_cali_state_is_terminal(state))
@@ -1780,6 +1800,46 @@ void audioreach_vi_calibration_event(struct device *dev,
 	audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	sp_vi_r0.armed = false;
+
+	/* The DSP never reported on this run: keep the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states)))
+		return;
+
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+			 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module)
 {
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 2136075d0e87..27952835714d 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1140,10 +1140,12 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..35daf763287c 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -815,10 +815,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_open);
 
+static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
+{
+	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
+		audioreach_vi_calibration_abort(graph->dev);
+}
+
 int q6apm_graph_close(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
 
+	/* Covers a graph closed without ever being started, e.g. on prepare failure */
+	q6apm_graph_abort_vi_calibration(graph);
+
 	graph->ar_graph = NULL;
 	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
 	gpr_free_port(graph->port);
@@ -854,6 +863,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -861,7 +871,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
 	if (--ar_graph->start_count > 0)
 		return 0;
 
-	return audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	ret = audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	q6apm_graph_abort_vi_calibration(graph);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_stop);
 
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index a8fdd73cdecd..16327961d6c1 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1548,6 +1548,45 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+static int audioreach_get_sp_cal_state(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_cal_state(ucontrol->value.integer.value,
+				       MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_BOOLEAN;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 1;
+
+	return 0;
+}
+
+static int audioreach_get_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	/* Trigger reads back as 0 so alsactl restore of a stored value is
+	 * a no-op; writing 1 arms a single calibration run.
+	 */
+	ucontrol->value.integer.value[0] = 0;
+	return 0;
+}
+
+static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	if (!ucontrol->value.integer.value[0])
+		return 0;
+
+	return audioreach_trigger_sp_calibration() ? : 1;
+}
+
 static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 	{
 		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -1557,6 +1596,30 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		/* Last calibration state per speaker (enum vi_calibration_state) */
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger. Writing 1 arms a calibration run
+		 * for the next (or current) WSA playback graph; the mode
+		 * returns to Normal on its own once the DSP reports terminal
+		 * state, on graph abort, or on the watchdog timeout.
+		 */
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibrate",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_calibrate,
+		.get	= audioreach_get_sp_calibrate,
+		.put	= audioreach_put_sp_calibrate,
+	},
 };
 
 /* Kept apart from the topology SP controls, so FEs have them without it */
-- 
2.53.0

