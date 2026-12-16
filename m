Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260C4606A33A
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rgnDy2un;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NsQNgv8s
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7A1A360268;
	Wed, 16 Dec 2026 18:06:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7A1A360268
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440795;
	bh=eMPw/NNNgqzwd6alg5ycLFqU9vOCiVMe32gM/5tOf2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=rgnDy2un9Hd5jHhV/vg4aHOwXkMsCQBsjrZfwogd3gTrlF/WBSyMjXrp78sdPTi3m
	 AilMXp1O9GCcOsPOnLt5dIQmsjLquCfhToMqMAys7yZ9A+zqJEytXZjNmBaEzNsclM
	 3nRA5QvLxTxa9xkqiJFRUKxoy4ZXYCAehpP8mSxQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2BC21F8972E; Wed, 16 Dec 2026 18:02:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4D2CDF89727;
	Wed, 16 Dec 2026 18:02:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 77145F804B2; Wed, 16 Dec 2026 09:03:55 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408234;
	b=NPA87YAumvWo0ceuUZycadwVNhs1xgykA3C/b/VYFcR86rbAh/TSXewdLF/is25Yy7vL
	 zIELI0cWgcnW9AlSzU4m3AHVdX+4ZgWiJnCoXO3OEAwkP56a+Ews/UULoXlPqsXoHk+R1
	 AFfQx7lIwvu0QWCuwm1A365FPSpAeQBSMVjZMJaTHw9PV+hLh3r6D+fQNRDI7C0nFiBNI
	 XrGvdVd4IGuSqbeJdxSpnSaHCgYyvHaV0TFR3m/8bhNqLKyaEoifTX9ID1E8I1PmsHLh4
	 bqyX2IpnVWlgeZdbqRly+5z2IgMiu6GnpJd2gVqhWwHgAemuEjGZ+cRTFrF9XmXsPag==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408234;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=eMPw/NNNgqzwd6alg5ycLFqU9vOCiVMe32gM/5tOf2w=;
	b=HpotoRFPI8rZLD1lYmr+SBJ6ZsiiasClxwWKtTz2+A7q3ZxXEB4TDPoAath0FKJ6+Ul5
	 fGw2nH9M9lPhFL3liH8K0kNNYUeMY9p5sazv446NZwLCrT4ugHmT411GaPygFLaVXg+fy
	 nbjbjbMiJo84EfbU37gv5hNaEb7r48IJVE8DzHTlPxWc5/YMSqjn+oZh4utG+fkR8/4oV
	 KTpMOtc98UzFwCAICIVTH1nNT4u+o3/NauXDFFFkQkmrvusvbyp//gZwwM2z5RCqpFarb
	 xqSwkAdbyK2ao40NBRUMx5wOomHV1y0E8fS057wqrO+kfF3fWJyijjwCS0/8LSyG9nA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NsQNgv8s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 68BD2F8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 68BD2F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NsQNgv8s
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7baB82148113
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgfxun2Qp3i
	uRz13yFVgrN+8700CX63E0+H3JIhASQM=; b=n2rj0KVDacTYuBmIKVv+xHFzxI3
	CSx8cVhBkLC2RD/+Mf0LG8W0TO1ssz+Kud/uwOBL3JXDqU5OlhqJ6ueB5FhR2PzJ
	djoLngZC7pBEbjYGadO/VhQxYkaZ2UuYpUejP7YQ1SZiQXessvZjcFwl8376Fvt8
	NJjKDExaSx8bH+G5U3nwau6YA1bCLKVHN4EGecVWmgAVzu4EDj/7Xc/MnHFxA/Tp
	W4ZyI5S0CNXRov+i2k/1UvByUDSxLJrBVtK6WStjNSQljayJGmyx5nEyVkvWCAlF
	s50mnnN1pL6Q/VFenO5pwk3qnVCM/KLG0z9hb32nYaFkK0VaRqnchKS8NLw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sp1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:51 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a17e2694ffso327922241.0
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408231; x=1798013031;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=NsQNgv8sTksOO6ye+GJ6jZSzv9L+/Qx1eIXVrXvkwFbA+Et9yr0VPe9wqRIumVPLZ6
         8ex7lrG4jG0b7zv+gc3tmaw6zuMrqnIAqmO1QHvb3fJpEP3PycyEGIH72Tw+fqcAM1Kn
         Dj0M8CPQ9eKmf2BWfduyG4b1FXH43qENPFeEQPEGE8rRGMKEGxe17T213qdwuPpUK3QM
         Kp1QDuy9OU+adoCGe9nlR9QEJKim1WekTffVYqJRgNlo8ErwOMg1kY3X9n9i+xOBaK/o
         thO/pOvevria8WPXH3am/H9YkTKScQJ0V0BHLIOhGaMTG5QG26/WloRkPi4yylew8Sdb
         SajA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408231; x=1798013031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=03PJ1dmwuJggTE2P7LmVzCFa5j6+ET4waj4AEm8fawOPnyrnuSgU3Gu7KWUhN/Le2c
         U5Kn+h2NL0oDorBI5+1CzkkOCoGDPFqwI8ImOTikJAw2PV4UbB8YucxfLHzgm9my10fY
         kOgfC5x9RN23XuHciEls1BbL6+zubOd+Ao5b2vuGvZhdT1cexy78jKdnuHuozFFdKr2x
         AZUNyP61LWn26J9AoR5N5Va/+19QeKQwNwIpVXsARKnQUgz+fDJTYoWGhC2J/9nwUO+t
         kCYcu6yNCuXmOdCLoYgQG75z77QhPBxX5u/fd27mNK0fvyFvSF+EjCi1JX25xKZuhQsA
         EeLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH25eNgXONkiVvZsCWMIqidQuEu9tL9UtnWlrhovutCtfAeMR/yKUxC2uEyCckH+1TU7YkCerGNj+vT@alsa-project.org
X-Gm-Message-State: AB4q+uGLu8xauxt6/XqZwc8vUEtQPTIWNcPhpyEOSI+fuUz7CU9efy2U
	EW7ovz9xxvUWeDsQnTmBEvtRY2pCjLGe9AtDcwqWJ4qzNCrVQPmBJaItv3ABMtDhZdLlLSO+lia
	G+QwNxfrH6y3wR86i6phRwDgCk4H5N95boVT9jyPEw3H6prg8p9Pb9U/cnzIq0oF4Jg==
X-Gm-Gg: AZFdTZdtXVxRQRaEI/jek7utTMO7p7sOX34IySCBXglDMu4CmuH4wszAbTXzWL6BwJ8
	ixhASumR5M1Mgu9osHNzItsc92/k6WtFaOIlnPB8l75SYDmq6na5ojecyAQ3uvjV52h6f/lpJvm
	Gh13VmkSzrlz0cut4TP6vI47FXQ08NxwuILuSEFicifUHnYbwnJz7M5gPLvSDzyX7ucLO69B/6b
	K0qw3YPcqDRZ/S9gL/al3emYhNxi5J7Rb1KfWECoSxyI0jufOiWB68una4HvZf4P3u7jYV3PpIG
	wZ1J92ijH8xRsd3teMGSSYW7lf5bfr39IXZndbu9M+ZfjAE8AuwL2LMN5ZAx4Z7t2Bl32nWsfeg
	GF6jOjnSTUa+ZbqXphYoMCH7T3P+2WfN30sAbIn2GdGj0piie+yQCy/Iq/go3Ld4an0FMSkLGf2
	0=
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id
 ada2fe7eead31-7dbd22f27ddmr284095137.10.1797408231130;
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id
 ada2fe7eead31-7dbd22f27ddmr284077137.10.1797408230663;
        Wed, 16 Dec 2026 00:03:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 05/25] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI
 cell
Date: Wed, 16 Dec 2026 08:03:03 +0000
Message-ID: <20261216080323.19893-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8I74RMfhGDwG
 jx9qehPOQBCe2uD5Z8fv2QpMV9Med4vcRTHIJrYRHpcWqSNBRrqzdxptJfeZIELCVylbK88ET48
 S8hEykzkUvaguxNiE3idh0rxUt22eYf0I0z1BhLnkV9jSuV44Fi5IhkmgkJHy0+Qg4PFxdqiKOL
 K31TrZ04/wZOzwauAvr15+XwTmeh2FYQ52T1PrRUdptMFR5S93tnjwX2JMX+tc/nN8HzE8Cp9ab
 V3AyCq6W/6865wezpOg84X6P4kWeZu6ETFCO6bRv1ARGSquo0mLpfyWmiKXbeo9gLZeg03GqSR2
 jGH8WdUDzfRuhEtSXvYjv0w4Cv2+fp+PmCa/NUnwtQSI+wEIzTFoshDgSduKodkkbcaNTIZkgsc
 Zn7HLt+wip1BSvCV/hEMYQf8m8C8f+mTL5OWDjW+BAUI8O53rkgMPHmcrWDAxXbxc4ygFywJupN
 H3Zl/La3Oh2HUbWyitg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1hsyoTnS855R
 aA72IrxhldAd3+TwG8AIFNnw1Km2merqZsrEcvzuBhytHCdM+oOVTEX03C0fI7MErJmA8pA4xjk
 DoeBofHhF4HldFjkQpq6Nh994SwBAHE=
X-Proofpoint-ORIG-GUID: BottKQ5mgYhR4w8iZ-AxQcjr8Lg1mas4
X-Proofpoint-GUID: BottKQ5mgYhR4w8iZ-AxQcjr8Lg1mas4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: YDJMNTMIFSLI6OIA7NJJRSUHC242PFCH
X-Message-ID-Hash: YDJMNTMIFSLI6OIA7NJJRSUHC242PFCH
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YDJMNTMIFSLI6OIA7NJJRSUHC242PFCH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

