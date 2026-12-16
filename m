Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F47606A320
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=knQwpgTZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfphhWyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yw5IWm7y
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4349B6030B;
	Wed, 16 Dec 2026 18:10:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4349B6030B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441022;
	bh=+tZ6aEIpDgh9zSUgkILajLujUsYdIg6zZVZVnQRatck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=knQwpgTZmnIylvQQhhcFxYRnPQAna6xRhGRFWF7k2zoBDCCAGdJpSWw+KVJBkvMLM
	 UHwR9xVCgd1hOaDFvX42/h4zgRFZUULlO5PhpqsW6UPJf/thq62VZL+VNMB4yPcRyD
	 Lt/LX9klVOwJ2Y9r1hu7SEUjzq/JXNTTa8RBpr9o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 92E9CF89887; Wed, 16 Dec 2026 18:04:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 38672F8988A;
	Wed, 16 Dec 2026 18:03:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7F83EF806BB; Wed, 16 Dec 2026 09:04:12 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408251;
	b=bTCdnMU3kI8Lsn7WC16D7HY6F8o7PiCZBwYaZTAoD9t54P0J4iwlTI0iTL+NTpFFxqp8
	 EBFnetqgD6Qq3G0SNTqOjt93WNGh5snK5/lXka81yq3cMrXweBdgatqJmGxIfpn4Xgzep
	 sS2gHklv/i5DUD81sykRx2FK4pcgzIWMTnkIVCn8ZHXExgVpzOEyg5dBJRYkrcQwyGiAC
	 ub6yiMQ94BfBfE3Z1USZy2c2Nky7/hJVZFiCGM674d44oOBqyRWsaaaH2SkAcvymcoitJ
	 wrht06zqR+rZf8bvoYFA76maugfsxxMUSk46LrE9WVX8oOsfIzMx2hJzpOWUb7fdKiQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408251;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=+tZ6aEIpDgh9zSUgkILajLujUsYdIg6zZVZVnQRatck=;
	b=E69zdLAjd42NnJPJNFSlITs38+jchz6fr2ULaUG4jv8CaG5MVNymp2ykhb1P0KRjWMBm
	 teAJgjErkcmTYgxvz8dtfVOsUnVG7+h1TtzJfHV8NxC4AP0C9OhODFIRsSKwiSVEwrbgz
	 d7l0FXcVKo10JezwajA5QKT50Q1cs89/18w95N6mkccaO6jb/CrAICgshnUjND7+wA04A
	 vmrElOWFI+CKDwr9pBxAhxISPdJ5Q0jWdSkYAu6Yps+IL4Ne4yzfNvL5SfBYrJHw2tf0y
	 peAqH3ucW6kIJClAbhFx4XLRtm+i/1tJk7x5oTOxe9MR7DWNifu5OMLzpI2L8eMWZYg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WfphhWyq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Yw5IWm7y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5EE76F8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5EE76F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WfphhWyq;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Yw5IWm7y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG5rEnP105768
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F1Lyzs67TKB
	7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=; b=WfphhWyqkBnbdPWbeEqVQMM3DT0
	9Sw1/8hDzu+jCqjHoNcpX3Kal6RSesH9SThOBQ+G8Tsas4lfcyc2L0fPt8JsQJi4
	GDpGBF3OqzGU8hHDMAI3nKK4GNPNBwrBZlo3VNhwdCcyJwPn3QykQEdpY8XJz9fW
	TBD2NX4sHAvHJwjOf/logtwujYF6kFXeefdSzruMrVkL/HDoat9zHoFfmka/ULbr
	Fw2bxYP9AZQradaqyfckBrIjlykMoJOrqC94NXPhBLUKnUDC1IufsQRWX4n0TdYj
	zwpn+v7qD0r/hcAdgybgp8KxwlpIH0e4Cw/KwBlJvs2+owiyMrz+afYu/yw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rguv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:08 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d2c7428eb2so252473137.2
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408248; x=1798013048;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F1Lyzs67TKB7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=;
        b=Yw5IWm7y0ls1EAngWIb288sucqBghZTfuLwLgDC4bVTPsFoSevdZ8sg6QTy7WCCYiH
         WEGXalSAmelpRnATO43cyWAsyqRcvs1XSRjaDsVu5Pb1/f8DnsPl3RquA2oFdB09qY9E
         qxb5n0GblHZxrVMzpzZ+EAl51YCXTasfiuzIH2uKrndRUp+PXbwi9TbIS9HRXQgbuXcH
         9CXrKv89Y6T5Fnp23s4FoLdpB7SolGgPKDVjjL6cO+CVrLdvrJl/pmwRXVWS7vGgii0z
         ApNLVkiE9glCMijU2iUdBATwssIJsbw6JvZSOJfXA3sB76bTR6xWRbC41+B1Dl5N9i6e
         F5kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408248; x=1798013048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F1Lyzs67TKB7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=;
        b=WkpYOb75x8IFdPZivH9zlsdAG+FjRouEPTlofkpKYxss4jbt8sIQegXSx/2ix0y9HN
         8rY2nL1PeU8hA+FbUABOg4aJrhesZxNMTBjqSsFpiId8OtS/pxeeMIiI+J+nHjekmCge
         OMi8qQ7cM9RXgVvgScuFo+LToRo3ykbBE4x2hPUDnYgd/OZbDazwcyPGOaWhdUZhn4Pv
         nE/mkRH5FyZ5YwMjNYCq+HzvlfJBWruCtiEnKPM0eJmp7+BJOh8SV2w+rM4Xp3Kw/c7z
         GnIjOtcK7mUm320G1+i6EIcwfLfhAdM6aitro413F1cT9ZHDnXwTholBVKwLui8A7VXm
         Lxsg==
X-Forwarded-Encrypted: i=1;
 AL+hErEKOgyhzmqPdfEjd3y9MFTYtzFf5P6mq7KV6hUN9A564G1nFvdTYJipmZ9FXqONZwIip3juimHFDHYA@alsa-project.org
X-Gm-Message-State: AB4q+uGClRqR5iFL3A+EmyV4GVrnHvdFZidNoxqQ1gDComj2BN3imao6
	tsdYuYLUTUAO8fkRWptA+tNZVH8u0dS3kVUVbwNNTaYPCoGQEzoicW7XigmUvDCH6Q81/L/CWSV
	bgXZ8tcpy+sFxQBGUx9liSnz5XcsTyHB2JOkUeCRZ1uDMnaPT23fNOh5psbjcGgf89g==
X-Gm-Gg: AZFdTZeH+AJVGfHuADrN27xwOMSHNKpJThrALiu8V+i51awbK69y56gZP+KZBx89VK/
	hNfqF6uTntrGpkxorn6f7anLApvtxrtZZQkgz0rcKCsSMfcTrUEd4vLhvD6Kl5ZnpyG+1CHr+W9
	C39fTjslUDMg2zdTKFmsHv7vFOhBQa94rWsZM9yHXECsaQXSCpAi9IC8q86Z/hfFsGis87pxCm6
	+7zwfiOfm7oRVJe2BqaC4bDsvT2GB0xjwxk2kaaodVhTPBKqLtaXTUsRJZq3X/9hdAhvx82QEXt
	ZBGcVTxwu3RhoeqozFPUg4sObJzYNnOaUOBuNa2POQ6KlEexPhSHwDaAsLoRGbvx7WMPnSPOxnL
	/lFF3vd3gg6y9fMR7DAfYd/aIeI7uc9nJGtS7zD1RUdYEjPaUVG0btnf2Izc6NVPKPv4p8lowuv
	E=
X-Received: by 2002:a05:6102:1481:b0:7cc:2c29:54ef with SMTP id
 ada2fe7eead31-7dbd03aa1a9mr873221137.19.1797408247865;
        Wed, 16 Dec 2026 00:04:07 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7cc:2c29:54ef with SMTP id
 ada2fe7eead31-7dbd03aa1a9mr873214137.19.1797408247461;
        Wed, 16 Dec 2026 00:04:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:06 -0800 (PST)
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
Subject: [PATCH v6 16/25] ASoC: qcom: audioreach: send static cfg blobs to
 speaker protection modules
Date: Wed, 16 Dec 2026 08:03:14 +0000
Message-ID: <20261216080323.19893-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+8CU1zAbTTiX
 dtTdBLcnS5X8lqhwkGrv1kRvXB3Jj/mi94sokiQXLg64hVALW0vFBODDIqvlUUxuZLUSDBSXSRI
 qHp6sHLmBtH5HSwErw7Xdo+QUI4od5S2kTStEvwALHigMRoz/AgD1YgeI+ZAET5OUZ8Z1J7eodE
 PA9Q1TWMevLSspYarmn3R8wwUeqtpaGHEHOpgBvd4TGMSZ1q1pGpqAPD6vCbqZR90bAZ3wt0VdF
 wZV/BAuFerQ1cLczbQXPNZqKdxzNeXkgjOgC75dfAZak6BaxwUsOiBaTwcUTbbZhsveR/l9fp8u
 SyyGjSMQnBZSf5lr8EmzjDXikNJo4znSbBFoLGipUqzwwAVciXq6Q5qWz7SpdqAiDcTSVarja+M
 l4VX7bFi6lMnk57rUBdO7xLxSQEbiMk+aAA/jg7D+aZXEvLIBO52UkN1w0YT7rSbgg50fNeRPCR
 W3X5I9PeVN2NKNTl5Jg==
X-Proofpoint-ORIG-GUID: IgLbOGxwz-KWjubGOELEkRV9WwTwcUWO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4Kc215g9R9ro
 pjc9jg/hPeLbWYgFJtVq1uDIgrMvmD+LqwYDP6h3XobnUjKiOf2zbnQclNB7WY8yVnlfWlZsUgy
 +g1QgCm2+3X2LSSn0+11qKwfbw6AKwU=
X-Proofpoint-GUID: IgLbOGxwz-KWjubGOELEkRV9WwTwcUWO
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2245f8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=BfBHQSPiPVm9qB1HfTEA:9 a=gYDTvv6II1OnSo0itH1n:22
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
Message-ID-Hash: ZNSA3STCGZ673VAPU32AEQ5YMFLZI6GR
X-Message-ID-Hash: ZNSA3STCGZ673VAPU32AEQ5YMFLZI6GR
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:32 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZNSA3STCGZ673VAPU32AEQ5YMFLZI6GR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 154 ++++++++++++++++++++++++++++--
 1 file changed, 148 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index bce31501cb4b..19cbb6098fe3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2026,6 +2026,142 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word,
+								num_words * sizeof(u32), 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -2078,19 +2214,25 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module, cfg);
+		/* Seed the module with its static config before any runtime params */
+		rc = audioreach_speaker_protection_static_cfg(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
-
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI: {
-		bool vi_armed;
+		bool vi_armed = false;
 
-		rc = audioreach_speaker_protection_vi(graph, module, cfg);
-		vi_armed = !rc && cfg->sp_op_mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+		/* Seed the module with its static config before any runtime params */
+		rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
+		if (!rc) {
+			rc = audioreach_speaker_protection_vi(graph, module, cfg);
+			vi_armed = !rc && cfg->sp_op_mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+		}
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
-		/* Roll calibration back if static_cfg or enable failed after VI armed */
+		/* Roll calibration back if enable fails after VI armed */
 		if (rc && vi_armed) {
 			audioreach_sp_close_vi_run(graph->dev);
 			audioreach_sp_finish_calibration();
-- 
2.53.0

