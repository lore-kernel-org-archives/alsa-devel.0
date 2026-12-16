Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E6A606A329
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=sclgdAkl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZekFmbj/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASlqNWbD
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C31BE60301;
	Wed, 16 Dec 2026 18:10:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C31BE60301
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441055;
	bh=b3TEPsbslB+Lzf0ujhj9v+750n7oimudqheufFgtBzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=sclgdAklKezhxrk2Dsgv21MQYJLMtfm3yTY+pT32Y3y9m1hPSfzkMcqTYv0mUbrag
	 zC1ml/w81AsRniKzJRwLROL6d1JhQc14qulO6CzNY6IqRqfRHCrzjogyf7AeJxVqGs
	 W9rZCPL5rDOBifyETOXMOxMTjV6HyNQhLUy4ri3Q=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F1EC5F89826; Wed, 16 Dec 2026 18:04:20 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 749B9F898E3;
	Wed, 16 Dec 2026 18:04:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1E5ACF805BA; Wed, 16 Dec 2026 09:04:19 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408258;
	b=UhYc2JWpaghe1JE/VXvtMqO1icNkyomBodu6zi4UvsHlWOk3oOVe22F5hPDi9d/DP1nn
	 nYhpf91mEAQgRQCG2vqqwVR+oBW2WiF5M6qWc/kHoNS/e3xJZ80w5loL/iJMFnvj9Z3Hy
	 1zKQXcf4bkWEBQsy2OV2Wt9KwazQj8h+kuCa7KbUTDFN6K891Qot/Dl/E1l+mcW+nTJly
	 J19u+Dx/iCAwK9UtsBPWjT+CkwZZkxtxsfmHBJGgLD8TTPdX5TD6wt19wBcS7qGGFhMQZ
	 EgElta2DAnJ7ONqCMPZoQZvG4vmA542O5MYtZ/Zp7wR7NbP3kuPLUR3KR5RKBI0X2lA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408258;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=b3TEPsbslB+Lzf0ujhj9v+750n7oimudqheufFgtBzk=;
	b=l7gi+fy+4Glkp948EWN6Gdlq66phQo4Efc6ltQrSWagwubWO+XeN08tGozLnzSVQeHud
	 Ucr7PrV40KxzHos35aUh3mLApNaweJ5X+WsFJkE2XnaQ35g2b693QrBKerbEDKCXMvU/B
	 24Cb3Nb8WT4bSRFRKf4acutYbdGHi35bhTsZ/cn3XL9zY51N8ii4O/QEkRtKLTSxKBX4+
	 qmxrRkZ0LSmgqFX558TEcfRQis9fEzgwJSqFPywUkCkNB7BGZnL/RW4Z1GDa1CjG9fM27
	 EnfgVAqCkNweAcG/mxGp9Vx8u6JncYQRWed+guYucKEH8kUBnv3h2RHDt4W2vKHXeLQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="ZekFmbj/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ASlqNWbD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CA0D0F8047D
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CA0D0F8047D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ZekFmbj/;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ASlqNWbD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7larM1573758
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=I3xULyPLBod
	Yd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=; b=ZekFmbj/WiOc05tK1jUT5NXZETT
	bSI+R2+JcT9ZEQW+I2T4a4d7vKHsRBgB/sFOTdetZs0T54zAAcEGTb0Q9TwkZTtt
	dU14iZyoYJ1/wedFaHfnEvJiQQS22rJsdcELUcwbRdn+F9MVawoS/y64pZBl4mlc
	EtXoev+PNmlvCsIGgwp3mTyrnM29NY3NS1RXvPHoYQbWD+LWh9xxmZRX5iV/70c+
	XLrmzGZPdOQhnFEODTkduKSVnwyzviAxN72PYYQSpugnBbKFIUaDUNNOeVcGXXOr
	iyeT1SFnkQfAkx7WaHcRbz3bY1FzEj9s3Rb0gel67rHi9DWnjwzV3JYxK1w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8upcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:15 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5f0286c75bfso514262e0c.0
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408255; x=1798013055;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
        b=ASlqNWbDs4p8STlOHtAxN03yJr10Mp8Kj6m1FBzaPGQCb161igj/4BqmBfl1EAgEHD
         cLu1Ntyptp9YWiJbO8K9Xc0iOxKT2Typ4bY0fl4BmFyyD3ZT4gIRtuhbcz84UjU9kLCw
         XZ/Kv/XQc9BqfgSVSszVP3IGJLMU0LuKHWxD00iHfndSbdr+y9FQo/nLH/9dIGYWOh/P
         3vfLsGvgFrbt4T846tQeZyLa57stzW6BxQY0IejKoaUy8q1sHdxmTsD3dXnEPOAPdqOv
         plBEd4Zgy5s9meLW4ZGbFBLevYhM3e8+3QmIQiLR05CUX98x4M5BU5RX9v7dUJiAEGYr
         ejNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408255; x=1798013055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
        b=ZXbsqYEcAkqTQ4DXZ0enpde3yQ0uqnsmw9RKjsLGAo5lyOthNkiTYuPzF6mBF538ft
         FaEwP5ZDLAZBOpHB9lpI2d/PNRvz/a3WWDYo0wYtVb3F2KmUHLcPO1uHUCFvMwEV7hAZ
         A8lmrSVPDJR1/UO5eMpFDD0ZlaQTCeXOsu9yQ87NmHe6RaZwJ7W5iVjdV36QoS2W5FFw
         vJ+YdFRXVlpIzlBW5nCrCSt9UZ5+aQA4iWVeVOIXxZbX1NNHbs2kpgggOJR2AuLCtE6T
         ej+e2IKXrGNHwQHUD+pvF0KkhpxvCO06iaovtygiqAlrFaKfKEzo/QiCDzP0HLnKBpfU
         PEqA==
X-Forwarded-Encrypted: i=1;
 AL+hErEY95iLnndZXM1vTgwnaaZkyYM3aa4osge1vLC+g5k7Mu7TqGuVH7+oGUZvQ3MOnNzYfSCI0EafI0Hd@alsa-project.org
X-Gm-Message-State: AB4q+uEGXRKR5VXRbifyqgtmiTgu4+vSf9/nRZgIs1mm+kCTruvcagje
	OVMjOqFW+WyYxS9C5P95aaVxwK6ts6MNTSnwqXAPV8SSHWszkQxVlO6SqkKWa1eW8bHgvXqkLJK
	IOOKVqYhrKBq3pUL+kTmGLWZITBMvxn3e5YuTNAoLvTxoai3kZA0XHpROO13nXtIgkw==
X-Gm-Gg: AZFdTZd23SS6iCZLJ+mKgJbF5hMxh3p3bgiMtNnQPMQLVlH+G19LCipTq91jJpaGLkY
	UO+BggS1vZXR4eMkDk4JCaPYPs5/Jna3e2NUX8VdN+KvTOb7JIpOIbaluqERF0LYvY4Z4Wr/8gl
	ADKPGO+AQ2wRAOksLHJC1vftmvlY+IrLyangVny3AXKAYvWGwMPc36a5eT4ZgtO/sGk6IW5DX0+
	B1tNCMkHGFhB5beX1yFHfCQAWO0OpKsIP0X62B0Q6nXcbz2Te1NEgYqA1z1dQ/ep17/5AGR2sPi
	0pfGbsCk3ErTDvmhFdZTgvxZxgCHI8ZxnpV/RTr3AJhOoCCuBUttXN8+GjQPx7l5TiAYVv5qnmN
	rD9+xD3l2BkzzzLrIY9uZmG3ia3caE3PWelIkOrlvR9fvo54Qda95C1J+fzww5GrBIeqGp/VSwV
	c=
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id
 ada2fe7eead31-7dbd02616a2mr1017460137.14.1797408254500;
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id
 ada2fe7eead31-7dbd02616a2mr1017437137.14.1797408254012;
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:13 -0800 (PST)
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
Subject: [PATCH v6 20/25] ASoC: qcom: audioreach: add speaker protection
 calibration state control
Date: Wed, 16 Dec 2026 08:03:18 +0000
Message-ID: <20261216080323.19893-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245ff cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=PtZXKgXIBpD1pWcnlbsA:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: fS3rXB6PWxkJAYrwqjSl9VjuayAN4VhD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/0mEyEsnTb9l
 K3rKPxcnxpHgLUDTgAqdnT05yqFv7lObSDAtrjAoOngMfWs4G8whsDDU3GSmjSp6eE0CLl0m81r
 wRTM6Y+BWXylRvTLOQRPL5LniNB/TU8=
X-Proofpoint-ORIG-GUID: fS3rXB6PWxkJAYrwqjSl9VjuayAN4VhD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXwO16oqDQ2zwi
 q6eK5dSSBFEfLF401K/aQDUTxoXX8sYwh4GM8uRgujlhwVFUVVPViM9T8/O1eMXxg2BGdiuqPhp
 LUrFpxo4Ba94SknIh7wr70DCkOXcUpW9bm0mCYObiI/1yXCDpJZ/Vkyzqqp9T5hqytkLinad6oW
 2HwvHOUM8+F2jD+HPsWLihPFthQwJkTXQ/qn7ALUMwQz4uB8B8w2IsD8Ca+3LiTy+a3aO8V1RjR
 opPaX4Skx+56OAEL2pY6GmDdlt7twyAxFTtHtnsG40bCR6u0hmkxnMoV4iU7i39VhQdMB+YHRVD
 lZpJKfT/+Pf6Zgnhfm4a4sFi2PQAlKDNBRjBZkrN4NOdtz4GT1LDpS1o3OTjVAUH/fmBZGrTXaw
 vmJf74XmXwFtSSFBKM2Hh15MxkIwMvTEZm/54NqajWonzwXKMDUnrM1YwWB+3GS3lLEb7gUasAI
 tgSCZ2F5uRYEqhkLdQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZKZQYBMOUY2W5VCT4M43COLS4T3D7EGV
X-Message-ID-Hash: ZKZQYBMOUY2W5VCT4M43COLS4T3D7EGV
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZKZQYBMOUY2W5VCT4M43COLS4T3D7EGV/>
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
 sound/soc/qcom/qdsp6/audioreach.c | 30 +++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 ++++++-
 sound/soc/qcom/qdsp6/topology.c   | 74 +++++++++++++++++++++++++++++++
 4 files changed, 120 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index cd572406f63e..82260a113aa4 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1697,6 +1697,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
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
@@ -1787,6 +1802,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 		for (i = 0; i < num_ch; i++) {
 			u32 state = cali->cali_param[i].state;
 
+			sp_vi_r0.last_state[i] = state;
+
 			if (sp_vi_cali_state_is_failure(state))
 				success = false;
 			else if (!sp_vi_cali_state_is_terminal(state))
@@ -1859,6 +1876,19 @@ void audioreach_vi_calibration_event(struct device *dev,
 		audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	if (!audioreach_sp_close_vi_run(dev))
+		return;
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
 					 const struct audioreach_module_config *mcfg)
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 18dc90b1f4ef..da33c6425e7b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1142,11 +1142,13 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
 void audioreach_sp_shutdown(void);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 352ebffdbd3e..96cf252dfe98 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -818,10 +818,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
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
@@ -857,6 +866,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -864,7 +874,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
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
index a5468d1c252f..966b7c08b8db 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1545,6 +1545,57 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+/* Last calibration state per speaker (enum vi_calibration_state) */
+static int audioreach_info_sp_cal_state(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = VI_CALIBRATION_STATE_INCORRECT_OP_MODE;
+	uinfo->value.integer.max = VI_CALIBRATION_STATE_LOW_VI;
+
+	return 0;
+}
+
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
@@ -1554,6 +1605,29 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_cal_state,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger.  Writing 1 arms a calibration run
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

