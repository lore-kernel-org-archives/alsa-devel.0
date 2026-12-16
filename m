Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72409606A321
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rqqZqJvl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZ/gjnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xj3FkrNz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DAFFC602F5;
	Wed, 16 Dec 2026 18:09:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DAFFC602F5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441000;
	bh=L9Uq8S4jabgjBeYRBaNONpcrH1pEk0siyZWknZ/GT8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=rqqZqJvlVHPL1AGvXevgMGqaPFUhCQ1hKH8uYVNkLX+QvtrxxixpxF+tkBuozyodu
	 +WpTl9zG28bZfTgjb7R5jA0BvUEhiiyvBagNXS3lNMc+YWSa7uSUr8DfZ/l/DJxueh
	 CAWpYVbYv4Ym8t6WsBZfesT5/Yi8doREGPdwgeKE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 192D3F8984B; Wed, 16 Dec 2026 18:04:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 68105F898A4;
	Wed, 16 Dec 2026 18:04:01 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4A6DCF8069C; Wed, 16 Dec 2026 09:04:14 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408253;
	b=jHWn2mxIVH1pkEqvYXAxtxqij5IynYSVgsV3XrTgWltISi+iE0sX5bF1exTeQ6XsGWvQ
	 cJ/RtgLsJZMI/7PZGxb0nQUx5g5poSq39qPz8jxKnupcCsYTdicT3z2YW4Jqhe3JJjNq0
	 VyXfO/Vh5Ofc5aOiILn5mkP0+fYENeUmW+qR+juZxH6hdCix8arNuWxpD+bVlRkR25TeY
	 FxV7d9/qIhVgX6PsXjCa0dktdPR8WzGuxjSwH0+KfBZVrWNR8rSUJWSkye26WYdTXUX49
	 Otjd10E+jQkBZVZXCHyD2jYIp9MD6HQAha/CgKE6eWvGr3WdSsbf5tMCG75NzTNfl2Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408253;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=L9Uq8S4jabgjBeYRBaNONpcrH1pEk0siyZWknZ/GT8U=;
	b=raU8jVjRgeiQAP2jAgy/OTX9/lQHuzlKCgkXmJi8o79Q3ipURd8bSVHVT/0o6ZCxn+yY
	 /ferORSAAPEJeJo1I0zy5llIRHP8cgz9Oq2Gnfu5lzgC24NLT0S1he7Zy3GDtSLbuOLTw
	 r9W7vCmIvYK6ucAek1knK8cpIWY6qp8t2wpT/F7ShefaLMIsGhQViVjY0/ZKpMQjJakzB
	 XtAohgFb0RiinGJXMITfJ4FUDlw5dNqwNruX0UABuwZ3BL1OL/39M95v0WZ5uY9+vGzP/
	 LsvbvECciH6ZXv5jAlFwJYu+Q0PWV5Lr4w7zPiPNDgzOuafGOKdAYw2DRGZopzGXlyA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="kZ/gjnj4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Xj3FkrNz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 15BE7F8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 15BE7F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kZ/gjnj4;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Xj3FkrNz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG2oKGu1906126
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=//U4gZfnHR6
	PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=; b=kZ/gjnj4O3IT7au4CeSWd8F389Z
	hPaLLGZfbGfCvuGqLKuafoHEUyJh5t94nN0c9dWC6U5wYJSQ0rWkTq+0asUNkPL1
	ON8DVVTGvXkgtrA4JuHeo5tkkbhah102RJhfZfQzaxArWHg7L4Y6wgfmRFkTlx76
	rBfcjMIZCXFSY1m+PEja7OiMFkHzlH/HMoEwEg0VDulSEqS8NNacHmH1RpG32tW+
	RZSaMxvC0qqtQLCJdPD+fZgkxwWBbXcfSiulPBgB/1C8DTk+LOKGU23ewdO6zcWl
	VM7yW/IwkSgMdNynTeDZJ2Gb5q/d+A1A3bllJA4wdVxcOlzYvK0ThW02YOw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftnec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:10 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a1067598eeso759603241.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408250; x=1798013050;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=Xj3FkrNzRATQllE6BHVqZaG/p2ihLJ0aQkarNulAFjZdwsQQT/HKFc5B2Ih3x245BF
         M29pQVZl9/v0Pu/sY9XV3shD6kNqV3g6NX7CHeUWykvmLA1fs7KtPRoEIyIFat8zYUH9
         gxA+QxwI7uDhJCBPDABxuBshgWeqrE3w8jNfgp6CuojPjOCHNg1qZ2CSPbZRCdu6OkeO
         /+BjiVMd6Wyqc1ic8hgh3axv3CoNR9FLzYihCd3VFMAi8+VJzl9CeeIyIjqP5dlQWx7b
         m7pT66ge6UYGZOdOVoqHjxDm7HCJyqse+yUwx+JElsLptwA4tBrC47F8I8p7GYlXMIm2
         cwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408250; x=1798013050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=tCt2mwNf7LIcK0L2owuoEIiLdrRL3+HwED576k4uhtk0niAdeboMQF5bYP77uKfJ5P
         y4DwODzN+ralcsSXxlsNMFY1UNHALk6yL8r6sH2iy8EP7+yP+vojHpY+UiFNMmFc9VS9
         l0V9OTJCi7F67kfKKdoXLjeEl60bwS4x67V5v4XBDzOuTlKpdzUrNHg+AvSBSaEqf8VO
         Rxuw9AjMMVQSP304XkqNAJEs9dNtk4Hp9cm/X0pRV3rII0xM2n/n3Zy+oX4psBgveVXf
         c6RkdUyO2mfIzS6Cu+/XPuKDCfiwuPOFl+wb/eyPk3vm8nGLRLWTIU2Yv1razb3gXgfv
         VUDA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOxXXsGZwOCNOdZ8FXQJKzrFETnmvvRpQf14q42PSkPeDr6CUCTfM0Qj4YfYFH5pJe3f87Gq3VRdSd@alsa-project.org
X-Gm-Message-State: AB4q+uGRo/m0CTdK3y1ASHUFtS31qQckTkGJleUKfdSaXZgb1Qpiqvw0
	s714o5gIHn4u2VjhmBIY9AockhSCLG7kTljfdlfa0D4tJJflqqFAfaBD3Fv/fc/yNxp7rGhckJ4
	oyfSBhG6jHY6hkNGwwI7o9hylAIOlNtQ6SD7zU4bt3XUZRLlzaaFNy0zEwSym4JtZBg==
X-Gm-Gg: AZFdTZeBsrHtDQMAuHtey2L3E7M0TWWUE6UjyBUqUnl0lmdsce/gMLVw5D87vD0Ysvl
	KqM0Bas9osOMWoiW79JdDySYp1eT/uLx75eK14LAE9FNXaJR/Q/xQk431Pd7DHNLjWwXLHpTDGB
	6JRQjZtNFWOF/rY38TglHxh4brhVYQViztwiwVFRmM9qtuRtUFevml6zrDQx/Va+k+5aAVJ1F/c
	1xvxMx43B2C/u72F28kTRlYx6NcG7hzsfxm56NrVU8Y5S4A07aPgU8t6h8TblDpxzUp9dxBi8Ry
	tH8h1IkxQPjFpKlPum3avyAx1eFBHhwoYwyyaq3yAhHvP1BNEODqLGT0Qqyt7G6R9ZgjY4RXfOT
	5ZsCtaVaM71A28HoawKQW/FisvFHCKqCCKGGkiV0L56Xlv4yTOJiq6PIT4Xncmw6pk4osFhGeeg
	8=
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id
 ada2fe7eead31-7dbd0222e05mr1008233137.22.1797408249560;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id
 ada2fe7eead31-7dbd0222e05mr1008209137.22.1797408249124;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:08 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 17/25] ASoC: qcom: audioreach: add speaker protection mixer
 controls
Date: Wed, 16 Dec 2026 08:03:15 +0000
Message-ID: <20261216080323.19893-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245fa cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=tGMcDJELFufbX9-zSLsA:9 a=1WsBpfsz9X-RYQiigVTh:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-GUID: KukHu0gn_oOaGOYwJeWHkqB23W_fQIOH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2TSSGIYpBhy0
 mat2y+T2kctxVOf9GzHMk42XuxfuyZW+hPd6iEtQutM5aeAXiCQ/slxmmSByOvBZKy/42SZwwFZ
 IcgPKN8sOt+71/+gtMHmES9oVH2tIqI0DHeuO58xsAmvLhgr3SMuEDJsRQryxKZAHWZTrKIafJH
 sTx5CGrdstddErRMQrcQ9HOnADcR9qlBGovVBufjOYKgb7PQ1ulNs2NzmJWgW0JjgiuyLWRurdg
 WdzmwnBX2XRwsVkp2JnWopHCAoVH0Vt0agyODfhGu5eE+XEg5NO++a5iX39nATs/R+Nn7ZlQQAl
 Ijk8fTo1PLjQSajTsTrRFMVfLE567SgsGg+OJp6dWlOlyG3XS511NKydzZfbwNJKJ0ofaiS27Jr
 EEmhb69E4YSOAnFR4PlpLS1gDlJT2my+NGmYk0+bzVsP3MyEYop5speM7dDIzOWcbFJROTUXQMC
 ARPKIcO4/oKcrUdw5Ng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX49a2zUQoTJ3B
 mWWavz+xZMBDuBVExV+oFAF7Bu/sRSFzEmjyKdj93g6k4oTm7cqnuv+84Get7Iohg9IfRYiYgEw
 i9uFpkt4me0GS2Q7WRVVGVxPpIC9HUc=
X-Proofpoint-ORIG-GUID: KukHu0gn_oOaGOYwJeWHkqB23W_fQIOH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: JQXJ34ZRDNOURMIG5MOX3JX37H4HVKZA
X-Message-ID-Hash: JQXJ34ZRDNOURMIG5MOX3JX37H4HVKZA
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:56 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JQXJ34ZRDNOURMIG5MOX3JX37H4HVKZA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 85 ++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 3b5485d0f53a..38f1bfd751a0 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1474,6 +1474,56 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1514,6 +1564,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1525,14 +1576,38 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	switch (le32_to_cpu(hdr->ops.get)) {
 	case SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		ret = audioreach_control_load_mix(scomp, scontrol, kc, hdr);
 		break;
 	case SND_SOC_AR_TPLG_VOL_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_ENUM)
+			goto type_mismatch;
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		/*
+		 * Read-only status: enter Calibration via the
+		 * "Speaker Protection Calibrate" trigger instead, so a stale
+		 * alsactl state file cannot flip the DSP into Calibration.
+		 */
+		kc->access = SNDRV_CTL_ELEM_ACCESS_READ |
+			     SNDRV_CTL_ELEM_ACCESS_VOLATILE;
+		kc->put = NULL;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1542,6 +1617,12 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	dobj->private = scontrol;
 	return ret;
+
+type_mismatch:
+	dev_warn(scomp->dev, "control ops id %d does not match tplg type %d\n",
+		 le32_to_cpu(hdr->ops.get), le32_to_cpu(hdr->type));
+	kfree(scontrol);
+	return -EINVAL;
 }
 
 static int audioreach_control_unload(struct snd_soc_component *scomp,
@@ -1559,6 +1640,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		NULL, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

