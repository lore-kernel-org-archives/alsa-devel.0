Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27EB606A326
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aLl4Oeta;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nf6TRlGv
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1AC14602C7;
	Wed, 16 Dec 2026 18:07:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1AC14602C7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440889;
	bh=NYkMObcPB6OvS4rYhM/zTfV4PWZqDx0dVGuDV0KJdKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aLl4OetaxpfbRImnUDqH5npyJnGBnzVW717PZ3W3BhqGdYEhJ0gY/nU9CYja8mXyY
	 AiT9oV/wPcYVnb+r2llC3rexDJsr7nEpzhB3CiYucACjS55wDFnSWGsqNVf4I1TJYY
	 dJm/iCfk1McNmhXgu/kVQKGQRN/uHr/OABq2RJC0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4C9A9F8085E; Wed, 16 Dec 2026 18:03:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DC749F897C1;
	Wed, 16 Dec 2026 18:03:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4D739F804B2; Wed, 16 Dec 2026 09:04:06 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408244;
	b=crE/JeXOFbNJpGC2Gt8RHTjdob/I7J+eww5H1vmIeZ0Mja3YvO/LroN1n7AzQZSVy0IR
	 QBt3kr0qQozFKxyvmE4aHwTYAAtobuU9cHwV56Hkss7KzYHPi0xA1K3H/2GwmeFh2ZEQF
	 7eGwQqYp7pH9k4sL+e/Y/gD2QhdZtWJJwu8IXl/G94iLtK6+u0xhKWumu5iHP24tf5h10
	 gmQBPm8Y+uL3/WUW+4DMprbAr6KD4bajnChcFnJjM2rt4SFBc47HSz4h49FgFjkZQui9U
	 uXEmuFwyzQaZSDk5KfP2FWFqdJ6QMhcwd6bXHH4VKY5v0RLcjOalXgqupYLdpYVq0zA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408244;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=NYkMObcPB6OvS4rYhM/zTfV4PWZqDx0dVGuDV0KJdKg=;
	b=BEelVVpd59CHZbyyaGo7gmySJJiRaE3+xtjEB22B0S7A7/CqGs8fIwxtgwea+AdiFgtX
	 j16RjZFa6uiKn25EZIIXvwxDwx4zxROalI1Ixc5BMJH22aoCyHAEdjSOOu9+e2qvLcqti
	 fcc8yBw8SaMwuzE5o8GiaQrOMuCx0vLooM7Ju/MGGSFvMxQvRt9OPtAUEAaNbvbR1VwZ/
	 1gkZUKdaWHU6FLt1SjM88OYNkwmBDyIZErggVXEh3K9bSKGw5j7rLN3X13pPkcTJN1Kaf
	 /db7NBUyYmTZSmvJD3fzs5Ih1Bcj4LmbxjBSue9ULR/XUBJ1Jj7wsd5gjGm8HFfz1uQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Nf6TRlGv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 9C3BDF8058C
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9C3BDF8058C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Nf6TRlGv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7iScx2148353
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=JbBE6od3uNtdil6wxVcKS2kYKAC
	eZLoZGLcuW5bfvB80GDNnSdFUTUi6ubZ4YgRmK2DzKYUb+N4HLVZ6Y0qzwtV4ux/
	cn8c1ZA4G3OKZGWmtGAo3RtYq1cjBEeXax3GPRYc9dk+BZa20bn3JUxow3HJGH0n
	uAIWNfYW6pQrZzsSXhcbLN7ZNjI6dczbfOe84ByUPk6RXrqNVN/S+2EApB/qC5y4
	zBx91YuRXwi6XB/1wD6PThOxEYYXO8quwlU3z4ZJaMSz/seMdNvhnYUdrnJD+1Pf
	82q2lhwfmoxyQDwRwBQEwnro811JqAQICH6tc/ltsV2pJUDIbJV+x2p63pA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sp3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:02 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-99076c676cbso364221241.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408241; x=1798013041;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=Nf6TRlGvSqAyQuOKF6YmjWjOadghWLC0cocr1DVZSUZ2d3loAm+kmCy4kHRy2yO5Qp
         QMIuO+8Y3poKRt7PcPCbD1y90RaUcz1HQujtz2Y0acqvM28wKtqxBiTqCbvkXKnWP84a
         /G3GVDk3qJbBbCN4XHdLbOoz1yAxopaI6dbfqY3I9D6FnbAdr6PjRepqnGYJzeRZ1Q72
         3C52HSpn+Ul08AdkxzD1ouMkhOVAPqSHssn8ZseKQoH/gtS2Yett/Ux0oHqQ9ISz29SQ
         rUDypN5dNDkmdjmHaXlrgS7OhtH+47Lduo9xHjsO6ppbIO/dEowJJhgBcxRzcyKVUPU5
         eZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408241; x=1798013041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=Tv6pVDISSYTS+3dBuoDwSxW8ikJu8bJQsdFj+s2Njc661CwTsY+cX8yx5a3LWs1vPh
         5A0sYgFE7LgySwaEkvLzAAWVTk+TZKBTn8S1/8GH6D4rOU3/y+Z1h66F459gI0XXSDXH
         CwilihcHg66xIstEl7o7M3wbHFrDPW+2EgEC5w7aw4CeZI5p5p/hSFiZ6Q/YJ2+UF13w
         FWIGDS33FZplQ0rwFVi6B5I7pcihZ9aFlvfRktThSd0AY05gTswVdLdrAKWcWEzs+WE9
         ECKDtSd6nb5pqIq5YkV0BmVTIqDAbBMfKg6ovT6f6NXcyyniekpxUXs0g/q4y4riP2Wr
         XaDg==
X-Forwarded-Encrypted: i=1;
 AL+hErFCwJHhT0vziFtNhWd/t/0uTBH/5SbDNYafgU7MTH2X617iIUQoowXSfAqcQeqEM28B5mWDcr+VZbod@alsa-project.org
X-Gm-Message-State: AB4q+uHYx1R2RolToOEgsLDmj/ZKL4eZqUAM1kg95aqr1qzMQMfDHxWJ
	EjWwppnTq9IEs6l/AwWZh6E/JfhQT09jqhFBpmBAVt/BOXhH22Zt4/yF5ZQRJWW+D8sm+VwdvbN
	R0WciW6UGMs/eu8JAaZ4bPd79Q8BaHhur3+kLad/yVv9da9kOKtQPvTJzpwUvwAt2Ag==
X-Gm-Gg: AZFdTZfFampQaliUgFHWpv5fjw3bUrSv43GKTkqjanORlWk/85Iq5qWlxmkh6Ybax+o
	PoxbiAx0AhxpVrXHx/y66UOK3euGgbPzGsLj+J21Ozx/31LdajxI1K2T+TiUSVTfYfXNnGvmI2r
	akSnt/tdAL20skPjOuGpYkhUqTqLFObqh5FVGncnUKAebJOuI4lxVwqNxKzOqvUOtwt9VCzVXZ+
	EcnCb7ZDbBd3Fp8pjiyReek2qtx4F7UScEs2SWSK8t1BgGbgGCXBtMi0wnpHeZyYtPzjNF4PTN0
	Dkh4VbPdkeziYxuagzQ5XdOhIFbbb7vXJvTa8/hXteZ6oUjPRmUitCpqgudsbnQtymMCa0CRCKI
	Bq72qcPP25HOdX+HGDVLXeMEv5dQ3rvMwhh22sdb6BFIzY7K9uwFgmioIKfzqLA3DMAKs818Hvt
	U=
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id
 ada2fe7eead31-7dbd25a1d94mr524549137.20.1797408241528;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id
 ada2fe7eead31-7dbd25a1d94mr524531137.20.1797408241034;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:00 -0800 (PST)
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
Subject: [PATCH v6 12/25] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Wed, 16 Dec 2026 08:03:10 +0000
Message-ID: <20261216080323.19893-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/ypV25kejoS3
 1nwfOmGM9TVN0+e2wXioGGAMShAEjlaiFgSeS0cR8UlE5fdKCTaNDkW/AopbZXyBesYkCejoNCQ
 XVgwQxYPXNUkTIPSB7OLXYQahvyoumuy7uGo+CitIZPEG46Epa2jmlGLbDhfCqdC7o+AI8vWDEy
 /vpGj/Jy227RjJdEBqsheAKrlI07ioAn5Br93X07fZUmLa/PudwBRxMkEbdcWq4QlgmorSi/HQ8
 kAEYbho4jwjyaDj76y0pI7TUQ1mk38VWfKnlb46UrAk8SMwyZjkWb8oKV1DwI790++MdBcN2aVt
 iL7VJ7PXuvnq8eNV+9KRK7OiwpLY1WBsKHOlhOPYZcM/GmrsvShLqBHUsufTXhdb+gEaeclnhU+
 XF7iJ4HRAqLyzffOp7mYv06Xmb778E9e8FQjViOzSufBGvI2oeGRxCTe3WkopqSkZAA8PrZPEDw
 3K6UNiO+e3REXMtHp0g==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2245f2 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+AIdFTAidDLR
 eOCkdJL43IbGcsc6r9T8HCaTjnxbvxBCiH1ok1hFRZ7jiueZ5ok9wlDBX/XT8CiZO4Y4zhGiBSO
 /q8B+9VwbIZp0+QNHYf5oZ7HISID2To=
X-Proofpoint-ORIG-GUID: Raf0HaTFWtLZYFtB9UuzIKTD4PQmJN9a
X-Proofpoint-GUID: Raf0HaTFWtLZYFtB9UuzIKTD4PQmJN9a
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
Message-ID-Hash: LMJM25HNOUXZ3NS3MV4QE4N6X2643BHS
X-Message-ID-Hash: LMJM25HNOUXZ3NS3MV4QE4N6X2643BHS
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:28 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LMJM25HNOUXZ3NS3MV4QE4N6X2643BHS/>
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

