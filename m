Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C54D606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UsbpF8AA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ze6r/Ln0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUACpsoz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 69D336020A;
	Wed,  9 Dec 2026 17:57:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 69D336020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835433;
	bh=wARU1vZfu7z4sW+ILAdCcYMC0aIUF9MN1NwaCPDseqs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=UsbpF8AA2CYlQgdw7r3o4WjD8rzWCq3Wn6949Nyve82NDwVTmjJI5ceTXq58yTKeM
	 hPL1R8zSN5EiRnWKgV5loWUs9M5toxueIXVA7hKARob7LzOqAOIiDEK86lJDmlUE1D
	 WZ1+d/Kz9RxfMetePuItrJlEnMgLD83OvEnhlxH4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8E878F80690; Wed,  9 Dec 2026 17:55:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 17644F8068A;
	Wed,  9 Dec 2026 17:55:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1763FF805C2; Tue,  8 Dec 2026 14:46:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796737560;
	b=HvQB2ZQLPnCDB7Q3G+xlMqX3KPnHWDs/4HCZBxsP1ZRL79jRsew6vaFBohuNOOXTNIkg
	 5vNaOGEtjRoKWrpw94no3MGP1JGm7y+iZt4afNzo47KjROiWR4KmBEItmNRpSoieeot8e
	 hHG1dfWaaJaSXowE2b/LMFrdjiQb0H6OVqF6DSHGOx6IfGaOFeHXxm6kAQv5NG2QU9Izs
	 Hgjm5zVxRR5CvXXC12ICCtBKCzfPdklGFBBLO2w5wpFGje5K5/ye+BdFyw8ewfPOfr0ha
	 +FsvyV3aZGeDfQyLkEmhHD7QwHKzA5Kn/h7nez7AivZVhhQ4q77m1f2gEGq24d268ZQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796737560;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=wARU1vZfu7z4sW+ILAdCcYMC0aIUF9MN1NwaCPDseqs=;
	b=f3+epr93bK6ag9BarI+ZKKk2kNJ+Z5Gf6cJLZfUw6TiCchCFTjBSU0xsrbjOofQ3NJRT
	 5c8LhVbfkZJkF/PgrIFeEk0lVaozubYfRYzCiruvxuO/sIaalmoOwkzc0LXX+viB6l9fy
	 EAERf7+x5YgL2VMGy8+Yr2TAJwkeM8NoZBZkwULdAJgbhWc8pZy40I8yzvuq7ZfNNaQ/P
	 rXAcj/ibKzGtRHi5G1q1X/jHBPWubXiUfeqKSdnrzIqtuk8FD8bN9DvHS/2KWRSCRFKmw
	 cJa6M94whIiwhAvxM6NvM8yXnNlSjPRSILT5Pf2zkDaDi1+dbdqE8BKmYtr369CGMhg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="Ze6r/Ln0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GUACpsoz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 13E17F8026D
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 14:45:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 13E17F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Ze6r/Ln0;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GUACpsoz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8DB2Uk3650924
	for <alsa-devel@alsa-project.org>; Tue, 8 Dec 2026 13:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOO
	z7U6gCqs=; b=Ze6r/Ln0EJYGHR+oCGcc4FRisyOCW1a5auO686grjgEDHNaaUBV
	cHZg34rM2CD2gyzXMSejoNt8FV1i/OXKHi/5Uu+mmizHlDlecxgidI7K7pW7AndL
	l7MomK9mm+NGgfD9Vw9qEKI3pshihcQeY2tXri6IARVA69QQOAxX8HPvBki1yvLL
	c2y54FG1PL0emU6IyCps7mfuq97dS/la2zAWDIkj4uQgi6XMd9IPBfRIVOWV2Z3h
	Pqkr7wopPR/JC5RUEDxm9EomJdWwXi41PF8QeZhgGrbXxTDjWfTJj4XGbMd0FXrL
	g4oSb9QI6VTmLSv1YTW9sz3UspTktWoOJpg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j07a9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 08 Dec 2026 13:45:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f20addba1so716654985a.1
        for <alsa-devel@alsa-project.org>;
 Tue, 08 Dec 2026 05:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737554; x=1797342354;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
        b=GUACpsozqM21pAr6mxhTtddKYlgjY5sc+DN9BkRBG7802tJtDt4EI2qiFeGLs53J49
         gGFMR82mSuCXtJmk0Z02aNxBvHAZ3qjp/pabsxZkwkVclkCStWDW2qOQpgOyOooNc7QI
         KA72bSiQxK2unUb5vjY8aImNYZVS/NqUAaipUIL47iuIDBVGfzf5cTXfuiYtCKKMt6L9
         tTExgtfv3lU09gR34//0llaP5WnCeTH0Xd8LZ0jgDoUkKwoUGcqO8K9s8QTasgjuYiMF
         A/xO6yfZ6ppaqoTEyLBcFaWG7FzVsJOwcTHa2E88yIKABCW7sjQDIAf4qi4LKUhfNA3x
         w1Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737554; x=1797342354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
        b=jJ7QhWMJkkOpHfdbe3lKwSg63vH8LPWeSOGjqyjDTPww00f2m734v5XFxnRvNlw9ys
         gclSNWPB2zyXAv8IiE0Aqx5bbZe0usJ6CNSPx5y54XBbOJwjn3VX/UH7bGhtaugAgdc9
         qHB2FQTaYN94AnYjsl0UBEnDnswzMx5GjsYhU9jI1D6TxUuEMm2mBF13gMOVqCN+TLQc
         NnEY7yIgxLydRwxrj9ChxgvMiWqjdLqClJE2ii3s7s4e888s6A16h2vOf9+G9uiwkQIA
         DHaaT6O0sa0Ef1DrLx9qe4F8lXxURstf1sNRzA3iF6ZWzpJy8qXhhyP/x90AmfqpounX
         l/tQ==
X-Forwarded-Encrypted: i=1;
 AL+hErECwleJIWcZL+sfbnp+YYnLImQNmCdwglYcCjQi9+xR1x7UXq/vfiS6CdoxqC673taOqlAiycP/FPu3@alsa-project.org
X-Gm-Message-State: APuU4Z8hvow6C2E/X9xYpui68N6k8ClOZVXST1Rn5cdWsE2vCLdzKOga
	UJPggzhaJgjSoe+4Mr7Q1dTWw1CKuFaCQBF7RvQXuCNuCci7GK78LuZTZyDGZ7A1EnDS7JJ3MBP
	Gfw1oWWopRd7YOgDtUFTCLMDAtmXUj8lZj8kNGNXZfNdaW3rFizWQ/LhELVUwJwAR+g==
X-Gm-Gg: AZFdTZcIJs3C8yC1Ty9xlyxEzpisxsdNRZM2mMIKzyiQ8VEEJLwU7XkmY7P+YWr0EQu
	RbMgmrc+sl0IW9HMlTpXBKphjdYiSbfSvMSyYxVDRSiTKCGxIWfrrE2/ZmkgKncVOWPoBkgyKPA
	dHFgYEikoZkozYqwXr/2TAhjpbftVlA10lVtLpirQWOyzDZwD1+YnNXWaicLvh6j2dpTUjawuRh
	wOLVxwrGkEnw788aQFv/aIQqjWrSNLwsC5AkAI2OX1bJy6tm/DggNS1yhYWO6kzDLBQKgYGFy/T
	vGwVHqxEnkFnL6tiyvItcR1eEwdvBMXeGOrqTnpz1o30yNPDEKxuX1UV9zftdIQ6rBCzC75hJPb
	k/9E9vixAPtKPZgdJym1yfjiFRrFfn7hv0YA0wYiIWplQno9qoUUEMLjGPwqA5Np1
X-Received: by 2002:a05:620a:2586:b0:949:7759:7faa with SMTP id
 af79cd13be357-94a82de1073mr1984217585a.60.1796737554032;
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
X-Received: by 2002:a05:620a:2586:b0:949:7759:7faa with SMTP id
 af79cd13be357-94a82de1073mr1984212485a.60.1796737553470;
        Tue, 08 Dec 2026 05:45:53 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:52 -0800 (PST)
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
Subject: [PATCH v2 0/2] ASoC: SDCA: PDM data-port terminal support
Date: Tue,  8 Dec 2026 13:45:41 +0000
Message-ID: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ES7AvDGUqQ8nApXcupcqfaFTww980ctI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX50LRuJ1tYLXh
 Lt/h8ENo6rzR/W/xX5lO3VfS/EOD6RSjdM+Y1d9RVeg7R1Bh4mCIplLpqJ5nsM7uoSK6L/zIdrz
 osjU8VVigIQrINBg/SdQenPqZFeuX4Cg0PH/uGh/px2HM4YWWevRXFtfnnExiG6BaFjCFTuYoRj
 +JN0SV/2m+c9UuTjT8HIRZT2zuUjinycGJuUu3UcoX3toq3B4dN4I/S6lcYLs09rtdNCV5pnzf7
 HbLyQV186wLunK7WXkSQBl0zkPoAWwN72sFdClc98UdA/yjBdJVt4bkvaslsqfvZuXjzFqh102W
 y5LqLUuDprVQzATrvN0Rp74iDqgCqrOK62MJhCwVS6+S+wF0aRBe93N/rsYvNNDRzF+4Tncz626
 oPQNPGuUPgb78uFMpgcq5koBzv2JlOmM/lHXhOVn/oglBD6bMCENOYtu7DS4OzGgx+7M3jcOPMW
 J74hADwa1E3t1oq15iw==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b180a13 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=t2ckbnmCz5D0wuAdOzQA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: ES7AvDGUqQ8nApXcupcqfaFTww980ctI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX+fWC0iwEUxhL
 uHhqaDVRxVd00Rk0ceIhTwpmK1yB4A2wRJDMr0iQ4c+IB4TlC5xx8G7LetErxrSBgaY1aMrOwiT
 JOICldBVxB2DhLXJsSXc4oRmTBJJb+s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 45Y576CYOXAJNJ6ZU4OIFZMI4TQKHFBE
X-Message-ID-Hash: 45Y576CYOXAJNJ6ZU4OIFZMI4TQKHFBE
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/45Y576CYOXAJNJ6ZU4OIFZMI4TQKHFBE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Leftovers from the v1 series [1]. Patches 1-3 landed via
sound-fix-7.4-rc1 and patch 5 ("soundwire: stream: skip bps mismatch
check for PDM streams") landed via soundwire-next as afd88e7ad781.
What remains is patch 4 (the sdca_asoc_dai_is_pdm() helper) and
patch 6 (the SDCA class_function tag that uses it); reposting the
pair so the branch can pick them up.

No functional changes vs v1; Charles' Reviewed-by trailers preserved.

[1] https://lore.kernel.org/all/20261020073856.1177749-1-srinivas.kandagatla@oss.qualcomm.com/

Changes in v2:
 - Rebased onto next-20261207; no code changes.

Srinivas Kandagatla (2):
  ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
  ASoC: SDCA: class_function: mark PDM data-port terminals

 include/sound/sdca_asoc.h            |  2 ++
 sound/soc/sdca/sdca_asoc.c           | 23 +++++++++++++++++++++++
 sound/soc/sdca/sdca_class_function.c |  3 +++
 3 files changed, 28 insertions(+)

-- 
2.53.0

