Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2960C60A6F6B
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rTIfJZgF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJU3h8GY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 761A560366;
	Fri,  4 Dec 2026 20:42:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 761A560366
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413369;
	bh=L7Ouef7CQ+7siwjtJGzR0a/xRdTeTLQmGw4bBk5lAds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=rTIfJZgFjs1rJVUQ10N7WcxenHCmv0WP1ErHUSpHR0P+4Lv4CD4jDCOh2srPWUD3j
	 0qItWB1Bkaxx6Z0oJdq0ChLRU4AUvc9R/rYd2Dd0ZP4Wob4u6t9hzfb6y3uXfu9T1e
	 co2y8GqhJpZVK/u0fBLAM9wv1trobugW2oQZUymQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C2D34F806FA; Fri,  4 Dec 2026 20:40:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 0457CF8070B;
	Fri,  4 Dec 2026 20:40:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 185DAF805A0; Fri,  4 Dec 2026 12:31:33 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383891;
	b=IdLnRwxHvxpsBk+LDFRBFM6QqvFuobgNxa+B+/ZMvzjFgq6/dv3U9DcY4GFhTyp6Zfs8
	 DCtproflFCmFsf73Q5HSL2s4tbFkxsqaOga4fqD9y7zjsBjorE5ULN+3MXNQzb7+PYZFj
	 sjG3UEXb2phoqE9YLyfUcv6htBW98WFkIdGcJuAiNRTBaBWESea6E++DnYWDYJ5GCF+fV
	 1mcT19yxqsjNY5O5YTKVu5CgmWy90019pK1EV0Pe96uEJDahVSF6M1NDCTLt+Je/RLyBB
	 /JtuSca0eVluKMHsBd7IAHMsYWopN2UvYiCcgz6FBOQOB/KOTJ5X50o9LX5Pf8P9Ypg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383891;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=L7Ouef7CQ+7siwjtJGzR0a/xRdTeTLQmGw4bBk5lAds=;
	b=qPSPRfIa9bkbMIFyW6i+KmEHfCGTPB5ohPFdBf4CiRYjL0osiu0lP8MchPg9ZXmkyk5T
	 1xeUPUblA5suSNAnI1NOsGEe4IeiOabyqSxVIEY99naPcvTUdeM1wWZugRjOfGzlCT0xZ
	 +5ynUwOCDp6sEe6ISVOtufjT2+1v59BtjOt70exoeH7bWDseHRh1TCOlKVbqWTNRFsR79
	 w8Rih1RRtolGWxQ5BEgeNZXKrX1Lv7awpIYPlBniPlNTF+288LOJKdYME7/5FDqC5W9bj
	 /NQJwRy3i4Enu3NeWqrY+Cdh/PtxL3pIEGDlB3Qi2rv01O8hzbqiX8iN8Frh8aEthog==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=fJU3h8GY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CF1C0F80587
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CF1C0F80587
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=fJU3h8GY
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIdp1840423
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=WmKtAPCV6psb4u9Ekm0AdSVgz2+
	I0uwODxmiF/7NAnFqgdlZVMfuA053IEqJyxgxljRXkjoSMK+acZmooomUscl5uo9
	desWVVvT2dtKzy3fW6ez+6vBRrEZbUtF0DQsYeypVou0SdXCLunoHIXsH/H5E0e3
	kNxJnYcSoiE/eLNTfIwxfU/2mzI+CymsJz6w4LJSVFvNHK9LmXFHy6plputIIuEp
	5jpz6SBclQmaXjTB2pQVDte5ClBcOMBEZj/fcQAZ8HX6Xqk2LXcVGIdrB3ETbM6F
	buBwWdHAD6SoImeV84tqasozA9TvalTOXqI+qTNreY6NXpmjGodfRhbQ7tg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps495-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f5844cb60so151826885a.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383887; x=1796988687;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=fJU3h8GYybNCA+MeiGxMR/cZKkqp2Z5Ztm5NEHGsLrwYj76w78z+wI2Uc7w3Dg+z/8
         r7Mxg7VTsHyPzE7tAXH4NdoIuj0sjG8H4rfIJQyvdkKKTlEllJomV6az5Osd68oHrkPr
         ffRhvnr2Uwq+pRxGXGeUalrXLkXTu8AGKTbAd0ln/6xGjoyTARFz72S3bs/V6wtxQG8e
         tl+1+49iR99IC99OL+XpmZ6rxx6fOCejIwvTqEmbKWM44TxnKF6H8yJV9u6j7Z649O1b
         cu8ohTJTBXhTeQ86qSZjcsK9utSDb7zvAKC91FCipwOI1K2qz/jQfoX6osJDa0yS+IDR
         McWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383887; x=1796988687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=c0wIxKG/gqciJwa7PHgj2XgUBPXz5m1hapZnuemCMoQViVLTeQDCwBxDUqaQxiM26k
         paM6TIaXdAoVb2IWx65VN7phVuxjAjJk8bpiLo9o7oIECocx5fO1p4p9Vm5XhONckKEA
         HfZGxZBcvvt0iU4ahOpjMzR0J+QDNCaxoKyjkG7KoG7eBXfZDTWj8ZVBBe6OYdvpSetE
         mr0OelAUwbg/ZNS56f/f3mCLktZGN8A9+mh21TZ/8QuH5P0ebe6Majj2AAJT9nJZLNV8
         DTjgmOJKyVM2AkOllQwDRP7LanlcFxlwUyYX4N55B6/aqLKopjKBH0hdf+XIzZGvBj0t
         2nQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGIt11rYhVPo851Ypcqn041qg/xgpFlGiFfUvlZzXszwKdzSsAw+vdxTXN/YzC1Nt9k+tyeGfEdxYkJ@alsa-project.org
X-Gm-Message-State: APuU4Z+xw/l2ScGsAxjGyLxdkUEH+OiiqOhDbJCNNI2kemoGCrChSMeD
	tXT4fDqmth/CM4tZbPSH97fzNxLlXVKGRtanAZ2Hp2X0WZrMhjiXkgB57OHqw5CgZOgnlhcFCnS
	idjUG25ubHF5Pb4TIrxRGZ/ShfBWl2GWDOxSuCSlIiHEUHycBStuIESOrN8OBKhkDwA==
X-Gm-Gg: AZFdTZcXWAcVZDu2+ZYV8F9vsbYzHv5hEOs6/YCufhM9AyWiEs2BbHOtPv00rnr48NK
	O6/bhVcNg8QKCU9vA7P5mj4CkHbd8dfgROPNPANoMIiG98tISRCW8VFJFylfnRhRjInCLRmHg6/
	fToGP64UVWk7SSwvflFgZ79lZsyVieK44p0hKOcf7Qokhu6Acu2KNjxqeNDJe7GSeekRO+9fqeW
	mAqlEwsUe7i1kfdzF8/XvIy7mp0ImWXHrYy4yv3ww78EltwFh1wOp+cKz+idA/Ofl3Gs+deEFEy
	9RHj7o8aT096YBi1G7Yo8sTIdFyVbGHLhtjRU/SPt/1/5OUFxvcfpvnnkQx2QCPwZPrVS8G1TLr
	m1QwF6KSEcxW7s4KsKdnwd0CZmGcI7+0763XUfduRNcffn9OOQjuUcb8oUw2lQkwY
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id
 af79cd13be357-94a722d2df8mr827719185a.19.1796383887266;
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id
 af79cd13be357-94a722d2df8mr827713185a.19.1796383886681;
        Fri, 04 Dec 2026 03:31:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:25 -0800 (PST)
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
Subject: [PATCH v5 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Fri,  4 Dec 2026 11:30:39 +0000
Message-ID: <20261204113101.1141644-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzLVUFZKKUize
 kjvUtn0IPDtMfjGss99gAYJtOiPwnIWH4GsLeV6mevWyGMsfYvYHWzck/sQeObfJXhDONja+K87
 1FCP9xx+azW4uTXu63HAu2HVwlchsOEa+x8ty1MwhOXO+FF64VWMSciUZncWF900xqvFWlY/bcW
 4VhH7IIzyq6rVilz8hdKW2Xmhr7I87Y+uiIgqnQhsrZiZBb+b1xeZOIYFKciz/NFWl7N5UUJlVj
 i2eTGqWHuCy/rQ3I/X6MiWeKZH95xn/3aKsBIfJoM3n/fw95eg1sHnZWk6YonzM59fLhGH6fuyK
 1sJVjWAQaqi63zjy2Z4w6/bpvoxOzS7UmIBlBs817tQweDpUAAOwt4P4RV/mEa19hVmuqAAvw2g
 Zf4JBslrNn900WSFRsasItnE6eEnmx4jEEvgRZtPgWMfBn9JcXx72VzBKrM+RlDtktzxym03+09
 5mKMS2dGeHmJCYQiL0g==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a490 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7O5JZpRMfafZ
 hiJNNoonzny9aGCJItux6MPh0/azpUcOtUnSFX0aqWM6GaWTyQmvMUPE9zdQ22EqxRXwvQyL+My
 C58Oqb55VX+rEeKqy9Ct0HTy2XFreVU=
X-Proofpoint-ORIG-GUID: AAOi5heeU5JsQkS0EfRITtW7DaH-ycIW
X-Proofpoint-GUID: AAOi5heeU5JsQkS0EfRITtW7DaH-ycIW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QXYOYLRXLRIGG4KDBPLQXWCLY2A6E6WZ
X-Message-ID-Hash: QXYOYLRXLRIGG4KDBPLQXWCLY2A6E6WZ
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:09 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QXYOYLRXLRIGG4KDBPLQXWCLY2A6E6WZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

