Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02AB606BE0E
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SPsodcnU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bz8P4BTW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EE7FD6021A;
	Wed, 16 Dec 2026 18:12:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EE7FD6021A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441167;
	bh=CqNXHBIbEJ+MTFS4g1YstuU1e0akP5CgPy7lbIKJqbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=SPsodcnUxgYWDJgBrADR66lY16mu/sB6KJ203lXFsfYXv5G2i7NRekxoqxh+Xw86U
	 RNoHUbTtqNkCLp71wFo3UqMycJdTY51FCFUDzNodECYKXrFScQtEZlNJN6KkbwONWT
	 R6TP6xJ+lWnvzAIOiFcXlK9QDmEWwlOJaK7pvWWY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4EAC6F8994C; Wed, 16 Dec 2026 18:04:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C6DE1F89944;
	Wed, 16 Dec 2026 18:04:30 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DC587F8058C; Wed, 16 Dec 2026 09:04:25 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408261;
	b=omGEUOjQ7gn8D1E5o0kWTtPnqvlyuvsmMkmpcAf0EZjc0pI9Sw3m7cimMnW9q2Jzc5Mu
	 H10G6Kty1TVayym4ax0YU/yaL8t5IBhARgqyFsKc+TZivhZX906zWWHKHv1lqVWXB34Hl
	 Axu2ABvafcJnhLRCPU4f/9CUfPo2z03GlaiBcRhhNykmniRIbDBhl8FYZvV3G6UA8FA5N
	 j8EdjTlfYpVFS1u/WrtoMgys4NR+GKniERgfvAoRscFjvcEXgwQeQc3eTuNCcOkKSf0ds
	 W3PkY8viqaBugFMlcA2GUYWCE+29+1tP+VLmyw/Y0TCP46bUlUc1sHwVbDb/58AAtXw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408261;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=CqNXHBIbEJ+MTFS4g1YstuU1e0akP5CgPy7lbIKJqbI=;
	b=h/LJwq7Pt4QK2Pq8mVJUlWCmMUL2J/WNrLrDBitkccvYnETu8mxQU2BKJwp8VrsvtnvO
	 5eRM6+HlzWmLvsRH/w6dKms0Lw90xHmnyHmOiNFkxofzLFDHsEEmWy9QKz0I97Pd7xcxN
	 m9XRftHr9TtPz7ZjbV0Wo2FvUtVedmEyK95dC4B0JLrdHfrHBQy8s/M4NSRyY/mbA8xrC
	 NYtgl4YnD9jn49gv9E+3Wle8vLi4t94dXhq+fnakZsDR9Ktl72dEgWWM/3ChbiXER1Ciu
	 kx8I6sPK1O1Z4HlgVmhadkE+3lrExiISlzghEq+y8P0jBRpuJKtLKvDnxlbS3s/casg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Bz8P4BTW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 72AD7F804B2
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 72AD7F804B2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Bz8P4BTW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7weh5056163
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kK98elWqHh3
	MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=; b=Or4k00XmNE7eAIBTKi8cFOMWQo9
	o+jKhef+SBHP4NRupuzOawPFJDowEdv/QgaEEcZNyDZxThOMH7gCiBSKcbhyoVx1
	Wfbi04Nwq9NMVcz7Jjp2kZBs6mb8KwH8IfawwXxKy1tt3aQ7Ikmsqy/GhrP7dqi6
	d+STyWzlvsydAO8yxRAHMvjsbTuV04U5GhPQ05QsuiRo9zJtnJRll/gnH8bMOORQ
	/g+YB6KAybZRVGVGQSP1pkVOGfsTGiwe8eJDLsheRdtxTd5u1y3GJ7gR/qD5ydzo
	2tMSig1HNeEgjUgUfIlD3CilJ/PZS2vsG2fgtXbddN72NVUZ1xAVXXNYcwA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5agam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:16 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d2d5cc693fso226142137.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408256; x=1798013056;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
        b=Bz8P4BTWv0jsV3pmHeQOy/0fmyEIpOImtzaLWW72XN4N93MNwO32iW4nvc5nbUaqZi
         8BW7IbBix6YcttG97VR/tapu+f6hp0Wl/M5ck0Bl2mAqF3lBWbWJW7/UA159JA9gcZJb
         6SkLQB61AyMIduuCSGwMsWlHKHl04tcP3VLqWFPV5x7BdiCZCFprUBnCf/xj8f0NHrP5
         +MVgbAQoauelaMyxDB/y6PaWUorUPWIsNfOHeTXvmzrP8PAe+Yqu9TvnRNOspWdeaYxW
         nIGSZTOd8f+xI9E3ZQiTswStMW/SzNaPCF/kBJPRfl7Ku1ziIVs/LBAnSfghSsLVz06T
         L3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408256; x=1798013056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
        b=RR8VK5dSS43PRl8u/Cvw32q1GDh3/I/yZGriD6kLgU6S1dIjhwk8AJhd14S8PdFQf+
         fGKG7vjcSC1bteHF/Fk581JdPbBkt+Qvl8wRiDgRgQwIAjGhaiRa0p2sgfXJSgpquvHn
         chkUw6+CDQEqm/VPFIqp3YzF/wWBU3eqrm9azaIOyP0Hw2yPcZYKvT7S0VkJOi1+L5n+
         oa5m6htGPz3HRzeW8SCMe3Sx5CF4niRjzEJbN2Pth7u7lrxVS6uPSVZ+4txgiVQJS9go
         j60phbW/pyGNr5g/qiuSuBApAqUcZHj8uqnsnvh65TT2VbGPtJGLoacxII7sen05Fbzp
         Ju8A==
X-Forwarded-Encrypted: i=1;
 AL+hErGc8NTSLjoLgYjD2tabBIDCRfxCqFbfs5xMebaOjjoP4QyjHuS84xvle23EkO4t6b5ssfWuiKWrCNTm@alsa-project.org
X-Gm-Message-State: AB4q+uEte1YaXgUPRfSJLH6gFEYsyTXnovGg5SOJQhNe28T4rWgxqln8
	UiTWCWJFfmJ+Jjg0fKXQ8D3uTwi8fefT8FYgnISnVHZWlVJskcK4W3NL231ljjo8FiRpRBlMing
	K5Y8nriZZygciVZZ0+cIrGwLaQmpF6CdL0tTdFADIVO0NdHq2c4hb07yocvQjXERlfA==
X-Gm-Gg: AZFdTZcT4uqB+Agv9CCVCRCJEtp0sXvGkQGEXjpprPG30HBpb0Bh/SILXVcMYOf2LmO
	+Pyq+ekYm3Sk5OhyfNpgcu2SS/MLD8wayUIHj/VnxSaFvEkXnaVmWcj1G6aFbMYlgdm221YXIJg
	fJtvwrYH3Oi5mxkofZalQyyUDFsvLA+5J3USn9MkCuQ3TDSr3wcgqL0FXa+058j8bJM/TUNPBdU
	Q834liIxFAd4qWUBYf/JVkmac5n5C8pTNgeqAbEaFyWEL5niEe9Umz3uVgLGxiCIVNSu8ft1zbO
	cHzt/KeJMSeyRJjQ0Rp/XVhOOta0ZtkrUIh4vNhyOrWGokA42B47fy/sWPzCYE5otWJgDaPTlcs
	un8jCXfabO2QnB65s7YdSaMW1RmNMTdhkLrX5Z9UYsIVbUWZnPwPZ8YRA7sOAGfLCp7/VmdYmwc
	E=
X-Received: by 2002:a05:6102:510b:b0:7c3:472d:be6b with SMTP id
 ada2fe7eead31-7dbd04da1dbmr846955137.33.1797408255850;
        Wed, 16 Dec 2026 00:04:15 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7c3:472d:be6b with SMTP id
 ada2fe7eead31-7dbd04da1dbmr846942137.33.1797408255356;
        Wed, 16 Dec 2026 00:04:15 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 21/25] ASoC: qcom: x1e80100: carry WSA VI feedback on the
 WSA Playback BE link
Date: Wed, 16 Dec 2026 08:03:19 +0000
Message-ID: <20261216080323.19893-22-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0nl0KqMj0jRN
 w25Dys+yjTX/twM07Y7cpoLaqioNXUWM4w6UOCbNXGKwDBr91OrdciQL82Zvb3Ssps9nvEsUuSu
 JRrznic3E/w7clm0UvuP9q315afLhFw=
X-Proofpoint-GUID: oRWxHa4md4AmayQmcpiCZYJRZZPSP7sp
X-Proofpoint-ORIG-GUID: oRWxHa4md4AmayQmcpiCZYJRZZPSP7sp
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b224600 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+0TYWxm4wPeB
 0ClmUmPREK5wn+0uU4wvxTAwogsPY102f22h+sssw0c8Cqk0E+BDxqE4WU3FID4/LpVJ1cLGqGV
 sXPxqqoRyQXXN0JMT5jh0wJ6GVi1cSWgB4k5EcqChGdHFOAalhWHzfFsSWCLSjXjvumhmZIKvIu
 KO13qO8bn8ClQCi2bgKQa1MyzmIDFH9GNP/2CE9HcE7urPk/vkrgP5RMYBE52wX82R6P2YV4DE6
 0Yv9OK788yTd6wTyPS2+1Msxp8q0IcEikxDKQ6V2uWul2XQjHETCFb2zVMtdJtnX5Do/8/jI4O4
 KJf5isOBTaqMgO8QqlcR9po6IJPpLW42pbxK2Ol0nJ1eQwWe+HPa+sp25wqm7ozZk8lryK6bilA
 28+pUfMGugyNmcJ10O1JZEARcjLAM7VlcvJ6AvD7ZMIDs11LVD8lpRttEDRLcP3V0OYgbEgeYgo
 XoJHtojrN/664VQKRqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: C2W2QMLTAOYPPKFA2AUY56KMYLTG237S
X-Message-ID-Hash: C2W2QMLTAOYPPKFA2AUY56KMYLTG237S
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/C2W2QMLTAOYPPKFA2AUY56KMYLTG237S/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 4fe86ec062c4..582136b39fef 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -7,6 +7,7 @@
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -223,6 +224,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -374,6 +397,20 @@ static int x1e80100_late_probe(struct snd_soc_card *card)
 	return 0;
 }
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -386,6 +423,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * WSA and WSA2 playback links also carry the VI codec DAIs
+		 * when DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if ((link->id == WSA_CODEC_DMA_RX_0 || link->id == WSA_CODEC_DMA_RX_1) &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

