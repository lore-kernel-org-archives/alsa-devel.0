Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2734A606A320
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=h2qpnSXE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RDRnXjwH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6438F602AE;
	Wed, 16 Dec 2026 18:06:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6438F602AE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440825;
	bh=nM4xCAD4o75Zg02dukvJa02C67wjkggyTxBu+aJpSiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=h2qpnSXE0LYj1t1mrRdv5s3ztRWpeqI5WqICZv/P7tk4NIa9+kVHitjODGA/LXt5D
	 l2cKQgZPz0xXOzLxz86O2R5eInsmyGJZRVroUv/dbuEcDeCYrZKnJhFvNYcFq+5X9t
	 SC7OFrUVXUHEfCg4EiIh5Tj13RhUC28pAetCn6sk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DC109F806C2; Wed, 16 Dec 2026 18:03:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 98B16F8976B;
	Wed, 16 Dec 2026 18:03:00 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E647AF805BA; Wed, 16 Dec 2026 09:03:56 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408236;
	b=hZAQonrLCwfANF0bKuTwgnDhI4MLzolIDGq58mvKGyOX8Fypz9FHJKW8RKtSyP2Z7hRl
	 QexuE1F5lmZ86VFxUeQzR71lQ/G+NAJuycKEXryhK9/j+O84oSaepZmXhSsCas3rDZlzF
	 fRhIUqzVIulMgv1vMvI4laVZ7dtVCxQEg51uUxEyhti+wf35n6HJjeHeVJCL/wQICJl5y
	 mKrqaJ0qMKmfF2mzNMxZgcYax1Q1x580UlDv/YH1buavQ9/ZCxlnanUmJ6ZVa9DEzUMlc
	 4oaWwOUnyTngFHX6UdghvsK/sbuA68Fhd4sJEgL3BPshEe9NM57hnK3mAvPD/vlb8Fw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408236;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=nM4xCAD4o75Zg02dukvJa02C67wjkggyTxBu+aJpSiQ=;
	b=GEZYOnkY0iYD+2TS+kkISseIFRZE/dYt9uWXQmvN4ytzYBvNd8ho8N/8+788+xET31cX
	 29PALdX/KRkr3GU0OM0oEEZl4IMRvrMQjI6pk74QoKORvWh7FfRnoVnVGwbNxPzqP1DPk
	 WGpyAg+TGkzExJUP8s7oofkW2mOD0aBsNQMwYV1JjJkHlgMiBj197ar0UZES5P5cXzBjA
	 3KQbWX4Iy7EyAJPh24jUVv0eomND97vPQj7WsjlsGKGvmsFuzysv+/LiSRpiXbd4XZlpR
	 YuXKKx2ZyYCtFgQe9TtO1vHMP/Yf58JnF7Tl+5IcxeHXVwJeP3D4Uo5nLYCotIVS8Vg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RDRnXjwH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0861FF8047D
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0861FF8047D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RDRnXjwH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG5rNLo105849
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mEdyDfpSnji
	Ni75pwVvixguKB8znmyWxwcul3WuSZHo=; b=lCg+iCE3mlqHTJxxtXnIUGOhrvr
	ouJloCPzP3OAF+9YqvWNJLXGerpsVlUwfW8btcskI9QBLLRgu/eVOGT33Nxo95dK
	O9t3INDW2K0Uo+MYVPpJ0uIUvaABh9VBKIQfGM7sO5J1DdkGd+pd8ymp5L/JTbaQ
	kyqJ4SdBHZK4MRzxRP8ncSTk89+IJrXNPt1jNHztD8WwbAu55C9urzVEiVIcRd80
	0K3miDoWa2Usb2XZQs1S+DlqLwb88lVpnp9641bQAAnAcr39ks/tIH4GcVuwSqD0
	3QIAPYNqaPtPhj9kPado9Ra19XCxWlxhxp2fk8cVR77OEKxvKC1/0s/K5Qw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rgsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-98a829c43f3so352197241.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408233; x=1798013033;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=RDRnXjwHQAVZ6wGROrDeoArQFePzeZPEHYVQE9qyETNF9vYOI9s8g2yL7YR9EsTz7R
         qxM3oLU2YP7M2Qpf8y/O931lREGl9015e4cTZqIhsqtCRRC+wkMEi88dOcIgJAlhbxIu
         BA2qpTFPhkvOUK8B9muMaodk/0wpqVB5v3C1GciNGX+HHmwRLCBe7cIHioJToxDlvYIH
         ZMYwoel77PfmLata6VKfBkKLKdPAHKMcqjhJP3Gk0zz/HOyQ4G3UdXkSTw0HMSgz4+t2
         +ZgrfSwyw4gRQ9yMYO4/roPLAUkCe1gWx5O83BErpXvmmrIcd9BqiSM/5xXh/1/V8/7f
         YXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408233; x=1798013033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=VkMc6dmyT0r81vmaDuCkBcL20JIkSUP9FIdfdQFCOyUfwGc4B6tpritr18mRYdNZEp
         92IPmRRA6zdtw4/yBj8QAv7gipBjtqMApDcngEZYjX891emBhWBhpHD28Ma5a/zRPi1T
         vZGJ5oEcthdda01gojXZ6BPeNWzvAOz8y+Hn9U3BX2Fk2H8gF+b8Ku1Zx9BCWDtCq5uB
         +qeoabHPz9g70LQV3/FmQKXYr/dGNam776qLN42+Si5h3ivZuGH21HZmpi9cA/8bicLj
         /ByyY9pE/6brYIiXEirB19GwOZsU9QRdokwQLMd6lMhcQqUbzxK0KC8Ej9KWjAJuc/Zy
         tiCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHI+UFc9EnhRWRyPQ/N467K5k0+4DfWkjFIaQnWKLhV+s1K2lobmXAexZxofc4ueQrpBtoW0I/ygv4G@alsa-project.org
X-Gm-Message-State: AB4q+uFCASd+roK4cMfYnlpmeZl9oDQ6QvOKh6UG8tOy25CI+9WlgAgZ
	dPPiEf679qQOnWWdedzFhglmZrbXE90iqRGM9AXWEmfSQJcHAidnY9I9nFW8p32TGiJARM/Cre9
	MA7Yb96ANaa28FnULk6XE6EUQ3ZVvr+kREWCbkKuwQ71O0m15N3M5WX/clHCM3CLKGw==
X-Gm-Gg: AZFdTZfwGVYavFaUxyreEHNXvEqXScBVv8BKCnCRQcP2CSUmARUI7qdPDsK8zzlu9nn
	IKzZkII4WBhiUc24BF3IO4uXFu6/gbOkBzRAl1rs6TRW/CU0gnlHHq6N3ijPkSdubGHchRrUrxV
	2L0oySCiqBhat2dsNrexxNcvm0EITYMmuOIZUTItG+B02sHkMivIrWAYBfWQG2S0muWYGn9S7CT
	3Z3buDrTAYDuPijzxAtH+/xi9yBxf0pQ1h/x5VbC1bjhpRqtIfhc+K6QOVUKnKZnqFmS4Ic707v
	sjU+6fM65NNp4atRqEeqULb++kLZyFB+w1/8voFWTgf12y8cnjchWvR7ra0760VrNpSozGWPHXe
	k8LKZk+L71C+9/Br+D7XvKWW+U1Kghm+avYxzMMqxFTmxSovYrFRlMoGM0e8J40F0ycrgXQyC33
	o=
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id
 ada2fe7eead31-7dbd25a25f5mr440442137.21.1797408232690;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id
 ada2fe7eead31-7dbd25a25f5mr440426137.21.1797408232104;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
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
Subject: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI
 cell
Date: Wed, 16 Dec 2026 08:03:04 +0000
Message-ID: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+Dl1nh7t9Ray
 bd6HQJlp1d5SC8W8XtinDc8P0I+gx2ZLnAurxWv9Vic+WJMUL4uH7fBfPvO4hUWgnTQ3eVtetLo
 PfdpyGV+UXP7dUHPCECr9O0o2PZRICQK3WwvFDuGfP4z6RXNUu6rg2aZ2VFKPpC8JoGrRoNZeqi
 QeYXU/VSnv+aAA6jiVKn/BABhG0KM8yLGFssOZG3aJvcEpZ5gjYhVIWQWen5qdSGmpWD1PmAbFi
 KE28Tcq7fQG9vNIci/YmHuZmyTLbjZkK0hqvu3/APv3Zy48Popfq8n2saZUAahpDCm8WJwXdE6e
 mkBgZF5+6wpGVgP2ufJVzxmLO582qSqEJuvtJ/cNYIZizD1rG/ANVHjnRT2szgSiPWqImkZL77k
 HLtsg3jUvaKFqxPm6g71j5dV91SmpiunolRgzBbfRb5v3Og+cHzeH+djxo9VDY8XiXFZq/3ugsv
 9JYvMUqMyUXCFiGh+jQ==
X-Proofpoint-ORIG-GUID: 5KKAXbVOjcOFDYG3xJGVgJsTbeY1IjSy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXyV3BiuX6SsNt
 tWF5k25Kisag50A/2PfVN0e5cJ5cHm/faynMzzgiWzDbe8YKFtqkMkxC23ZvoNqOidMkbiAHdHn
 JjHiM5GVQaSpWwY+DUmhNJ+4/YeRNRk=
X-Proofpoint-GUID: 5KKAXbVOjcOFDYG3xJGVgJsTbeY1IjSy
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2245e9 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=OvKpkuo21zVkkKGiR0gA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: X7OMETRVMUCD7FMUDUJ6Q23LAISWRYR3
X-Message-ID-Hash: X7OMETRVMUCD7FMUDUJ6Q23LAISWRYR3
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X7OMETRVMUCD7FMUDUJ6Q23LAISWRYR3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Mirror the wsa8840 binding: boards that wire up the VI sense capture
DAI must address playback and capture separately, so permit
#sound-dai-cells = 1.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
index 098f1df62c8c..c60b3fc3c023 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
@@ -48,7 +48,10 @@ properties:
     const: 0
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
 required:
   - compatible
-- 
2.53.0

