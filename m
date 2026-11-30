Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86034606A33A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=r23XJF4m;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gOTxX4QE
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C392B60406;
	Wed,  2 Dec 2026 11:46:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C392B60406
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208394;
	bh=GxJQRSRKHOXLYi0Jct/4i7YOZaZbKNlmsMUVavZa040=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=r23XJF4m6rZONO2Hq1ehlM5COnoD4FAp+qcD8qHkMNQ0bPyXO7SMAtJ3Zab1mADyO
	 MFyflYJNJOhL64K1BSiQwIm4vIjTf9qNFBY8XgAiHKh3eyXGXhgj3odG1SBobHUSnA
	 UmimkUo2uSSyq6/Cq+AMKWh7xYGfTAF17hadlceM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 32340F8999E; Wed,  2 Dec 2026 11:36:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C7505F8999D;
	Wed,  2 Dec 2026 11:36:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5BACCF805F3; Mon, 30 Nov 2026 22:23:35 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073814;
	b=L1NGyR4yjtVYietmBedTkuGWfekHgCSaDS6koKv7OGPZ2J+R5lUxdCEmh1BPPrFx9JMv
	 K7fNuLf4PRGdwFHVhgYjNvFG0vRPs2DY6GXTEhcWVIreTkI6bXhbdUp9KjqN6LOQ76FRH
	 ecvKDToOQlupUZBk9/elk3cSKh282GwYZUCmWu7cI+cqSZ8CUoIoXJhE4q3NJlOBE+rKv
	 GaNFSgqHQMaTBHuvVnuRgRjXCIfOdRopYPIpU9A5s/B+gNII1Z1lHFWCCnQ7TmOAMudN8
	 xrkE33GgE+rHpE/a4AoQRx6mUG018X4FjcSDv8AJUynrj5ZmAVMiTW22O1fUGGAcc/A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073814;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=GxJQRSRKHOXLYi0Jct/4i7YOZaZbKNlmsMUVavZa040=;
	b=ly+z/5fBUwoSbTzLRixZwZmnOnsuNfUUXd1JpjR149WLdSvpel7vXE49cGCfODXdpVu0
	 w6YPBx41ZOMumiBOxtK9WXzOcS6tPH7PM38p/BIjTxjKYz0/dr65IM5WMlaG4naxXmCx3
	 fgjJ2MxdvitcPfndwa2ifYMebC83nLnpU4EPBVrVCUpChOuO2DOsouahy2N4tkJT/xZMW
	 morRS6BfoixYTneyHAVpqzSycI8wlKZgFtIsQIjXKvIrAI+wmEv7Gg5Ss8f441fmcYcF0
	 ZtoWuYhuGfNaB0BLBXYc2UVJdRafN5rqTWhq6+x8lHOlvvPzlsPEp6RUODpiYsp9djw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gOTxX4QE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4106DF8026A
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4106DF8026A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gOTxX4QE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQf0N3186964
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HpadF0RTs5C
	CcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=; b=Zc9Cl4hdOtHpK0WijcAHd/J1j1f
	cQbe1tZqIM/YoFvwjLSHFG4YhdT66KcgubXX0Qlhf1GhcAmeJHrMwltt9x1+xg/t
	kY68/i7cgKn8t5VIxeiYxJ6GjAG7GOTcEo45Hcl+XSEL78mBkzaql+wCA13pKePx
	PwelHXBx8HBwBRIvQzGahIl1h1rFl66yEav4Vf1MdJAwAXTlykmO2IdoPouy8IOR
	OnsiBe4moAZZf/PhRXoDH10FceTnx1Q4xVJ2kOJcZdyTGU4YIv51MlXlNTSE0LnG
	cFNhduH9xGl3sMZpCD1OGsVcre0IBhXh/B2Hg4nrgg7hRqvDDK2OaREac/A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9308eafb465so2091138185a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073810; x=1796678610;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=gOTxX4QE7F8ryGTEfjGuNR50YTkinhtkYWbmpCEOL4Vdf6XrAz4tkzRZ2R3eYrMePO
         R6PGj9D6bsTL8WNiq22o8S/womkPJ/qPD7ju4z4qs931uYFhLBdRxcHv8BSByRFLb00s
         Lnu7D0DJxZlhQa7DWYXSQM+Oo9CxOnQT2Ln1V/rovmswa7lhAw/PXLm6yrzXa5leoJKb
         U9Eze1cG8vv3kyeSMKmqSR8WkKCdndSuMPXlYA5qpzAHMs09qIz0tADOCs5oxsejRIh1
         wrwpJ2rvU4cMGJIBYYgJHHzjRxTD/ffRC/Kx7wrWKPkUpAMmVYn11f4ww4WmNYbfN3py
         1n+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073810; x=1796678610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=RK6F8NhHsi1HYmia4pYT5eQmCkwgfymLHIWKmxagzA9RyVs8Cfmd2pM7+bBDCalQOg
         drhnM+sYlSksJWrPW9B2cIgjrUAzpt87Q/EoYYTRhHxJqHAP2DTW2HiMEQh3tB9e5hE1
         wKgYzKUcBhGPFmUYZYaRq7WjPDEAJ2zbUUV0yE6Fiw12HVk4RU8bV3CqErchteyyx6/D
         z7r2Chz8q5GReq6YtKYPys5rhFe8746vERMQVI17UCQhy0fa4B0y85clUnEFAZdv+Kq/
         E38u1o35BciksX6b35E/KOX/4oBmq2k492h8x6RJgrSdaXP4d/e848d1fkPSj91tT69L
         2uNA==
X-Forwarded-Encrypted: i=1;
 AL+hErE+AOvoo6ifYek0I+SSOcCEoX2lhv/5TVnjOf1WXHOhDPEjsOUA9RPHzCy8Ez4V427XJwgJwY6G5ruO@alsa-project.org
X-Gm-Message-State: APuU4Z/GlfUovIIbQMiz7Ydwi2TrdFfEzLY7MBVs2UgDbXOpzu2Cvge1
	svY0Fv3ekEWyUdt9NDQ7Op8SLmBGVzPkgQXYvZd1ljGTXhKvaI51ch/809o93IKZgGQ8yA3+yB2
	lfVjNHLa7BMrhqOyhjlGqhg39VLB3Mqu62JA/ihyrMU9b3OkJvkZ4/bllgIvxBlFcbA==
X-Gm-Gg: AZFdTZctdvMFahkqed70GmGYJpdAj4E6JUHsYD+F7VLAq1srDK/f3xBVhou2g8aVQ1s
	+0IPv6upxpZjguyJdeJw9RxgHA5YBq11VDsw/74xMI7F1+rT3BWmZDLbxQMmAQwnKh0MM5FYqFO
	ZIProfUeGSCoweCy0sccu8BTFKsOfLtBACpvHWsWv6kLyyIC1tKeRDtdzt3Y8uMN7NEjrUmR0qu
	jD/XY9QxcomVcffO3arqp/KBNDZQE3J8wMASgXcAh81/hQSTY6rjnSkW4qPb2C6xXFswfLbKkaB
	L3z5pQMneoLpYZfh+KFfmFBn966z5W/wNDFcRjnXZKwKOqGC9UBMfdXZFXYnRo9Nyk33m8XVpIo
	HNz3xtNk3qwnL91gyaVnm1JKNulbs90NdXyb3pVgeXJjq/7HnSB7a9/AkmZtuOsGE
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id
 af79cd13be357-949bab4d986mr6351107485a.73.1796073810253;
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id
 af79cd13be357-949bab4d986mr6351097685a.73.1796073809313;
        Mon, 30 Nov 2026 13:23:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>,
 Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Mon, 30 Nov 2026 21:22:45 +0000
Message-ID: <20261130212258.7376-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXx12zYRkA3hgI
 ohVCO+/1ecokqjd1OIHPdqBei0Y7RoWjCIlSmvVZLOT1RpWbethVkfyV4Ey4jripC2cyOqFjj9s
 oT/7kc82CUq1Te1p0hFzdNnNBehO9R8=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de953 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 1qrDXQrE8S2c0qwNGwtqTV_2rnCzXXE_
X-Proofpoint-GUID: 1qrDXQrE8S2c0qwNGwtqTV_2rnCzXXE_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxa+jSQ0Rao5p
 BoDZP68K5sUrI8g6PU3MeoLS88ErHNpt4aTVHd1amhOPvbH0TdwUaZlwVJE/Zr0wSjjQL2buGgZ
 rNYyJUxFm7//poeewISglOfbdOfaK7LBL+dODdG6uuRkicBoE6EGzSnsOlhLDM7m80xoNq5Fa97
 az/EqxTnjVLEWmRzzc+vdIQ6qB6JwMXVCU2k6ldc4srbyRTw4v8OL/OYH0IIZ0VrLgj3C1Nk/Le
 fgusM/l0bunTpteuf14n+3gvDJVkuF3vPFEgPTlCHqJpEg4nFa+i+SU58yBvLiDU0cButUMkoEk
 X6s8ga6T7JwzAjWrAirj0kJ9Ia31kwz51VHxxd4kaEBgP1KoeBUcAugEZW+eP6BaD7R80q95T4M
 aojLNzlzj0sJgaJhnEkeMiuEexuYK5Nue1xpaT5x+p22zbnCyV2T6uEpkl5mSA7skt56vpPrgtr
 DebFpSC28pgjdl8Gf4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: KZHPUKDEH3JDI5G4DIEAWQ7YINQWDMYD
X-Message-ID-Hash: KZHPUKDEH3JDI5G4DIEAWQ7YINQWDMYD
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:18 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KZHPUKDEH3JDI5G4DIEAWQ7YINQWDMYD/>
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
index 362f30679020..09d10b005e64 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -204,7 +204,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -224,7 +225,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -780,6 +782,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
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

