Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF9E606A68E
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=oGZ/LZOt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5h4+kMw
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CAEA760447;
	Wed,  2 Dec 2026 11:43:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CAEA760447
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208223;
	bh=75hN07hjUG4J4AIyMMkKTeP/PEEKENBSfoitIlOHpeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=oGZ/LZOtThXR88Bou6/SbsPws5pVdaguFeTZPFgNDSXs9JUf+M+9xuwVfyWXs7Yh5
	 rbAChkD8g5dU8B15cMxgQAbJD9u5x/6mvLC2sseedr6Fd0bvsKzxcIDk78Sr/lWXfi
	 lMD8dSGMNNUdCpEqh0FLfwZo3fvi0FnNERyPXSvo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B03EDF898AC; Wed,  2 Dec 2026 11:35:37 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2B4A0F898AC;
	Wed,  2 Dec 2026 11:35:37 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 11607F80525; Mon, 30 Nov 2026 22:23:19 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073796;
	b=i+Qcpch/Q2zFF3bYW3GH++M7HTzQbOxE7JS0/v3N6/sbVZATvGrZwEV87a6vObHf1AD7
	 j6m/vgaARIOyT/Ox57sxmtyDRDkEZK5SNVJTdb4rBLd16hiSA4pHPHLfS1Ftny4C2rngP
	 TBf1o2isSFLBH6oN3RPPsQZQdTmWkkCdu/Sv+YM2hgdWeLjf4hvX++kE9Duosi+anScYN
	 O+eNOZzfRJ20XmrbPluVPYT/BA9TFnt1hjmlgZPdmKT26vxjl/JRUSO8obxqgPHmkHHz6
	 vmz7utRpJiqJydCbED719M4BXJJd5TU3TxRGJq85CTwWBWb9dgklGKasA/CcaspKDgQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073796;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=75hN07hjUG4J4AIyMMkKTeP/PEEKENBSfoitIlOHpeA=;
	b=BKLAZ5PyITo7wRTmD8ibCS6eX76SxKCXkF5jZabZ2PpR63dshydGckMN2rCsVDg/Q6X7
	 pPunx3+6dIZjF1uWdbmtkhh91Q7KxyoNvNQvndcpxI1byN67kbh9+GxwgExWqSB8AV33u
	 Veo2myjWI77fTZ2u7XuFjkVgH2kEyarGSeiRst3w3u2YhgLOBEpRjZd+usVWODvXPNj/q
	 PKrgIDm1eHTEBqJeSHaBv6UVjlX8nqsEYkNbN72aIEd/pj1J67/iuToCZ+sYYDK1w2yeX
	 zFjVUOM64T3ej5X7rblHdskFabHcg1Zp2gaidPh4KBXDt85qxnEd6fGFawHfGD7s6JQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=H5h4+kMw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7239DF8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7239DF8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=H5h4+kMw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQKsA4083352
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nz8BjQY90Zj
	DAbLji0BuoKMCvbz8SQXNDy64wIluF3E=; b=UvJyZd+rBDt/wKXtqWf7QJmoaTd
	eae08j9NuIaqR2fx+zuayk2RcflOn5NSuFo7kvdidEKm3RW7aDiR/NJSwDnIyU1E
	Ii50QZSAKrm1U1z0FvTB7FCqT07H+irsxuc3qoqkUEqNeUTG9m8EqXaojHJqcjjd
	HFo6XL/3W44w1+bXPrm9uVL1vuBQrC5kMKObrdivf11Prs0sz6AoResb6/+a3wXO
	EkerV9/Z+jwnxZy3EhpnkIwSJ9EEwC18Eynans5MSKO5BydUwtAe32Cf4XDfIp6J
	1zrL/7Jfm37ucCQu6FeytiUkvd1u7nsDGYIHX6Hb6y1PyRX5VEqEGQYfmEQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda8g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:12 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-92134f1eb00so146416256d6.0
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073792; x=1796678592;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=H5h4+kMwkHkdHMf9dQdDI9pdyA5FR68V+Ir87B35PNEJWxWPjLs5e/SS2B56OsVTTM
         /lQFEJfc0CZEv7Mnx7XIU7QJ2RA5ELmWXfSUzExeAIHqsL1xVHLFaIzrQl0qmJe090Uq
         wm5FIlEHwEw8SZdDouMuEvusC+1PgJGT22ienxx2+1zGCiRTWRigD67ZD8UCDcSRtHJD
         FGWsPg74qGnv9P5ccZwPNPy50kiLudZiiUypSCWZaOI7J8OTaoc3cqzuJORSZQU94vBq
         DaH0hHKkQzEWsdBxltHVjRMfX9haWRD0kFHQ6mTI9KQ46JDqOj3eHLYWOUkbskZzxJxn
         aQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073792; x=1796678592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=wngq3QHa2emyTVhHUniUSZr8M56q/o/Iw+yrImebcN7T0Mg0JEPzcGZ3bbuy3RDe0e
         aGkKue4mbs6qoO9nzvd06HOv0JST/PKi9OqrT+MG7Uskn6qiN+Mt9FHGb/bkecTICAHy
         WkkGhDJPuJlL8pJ97E5V9xpb1sqep+8WfzXqBy7E4m6L7HgVtrQUuQk51OqcCBQZ/zBz
         GfSvR28oR1JYja8eO8wu9ms4BGImTDPaEHtYyl/E1KS6IgOReZwbtmgvzHHqhJxGHAHM
         OcSqpXpta6AAP8uBUIi5XB/Yw3vH2viLsP/as7wXsHfizKgopBD7Zd/5QJobwmzfSkbL
         cv4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHCPglnCBNVVw05P15YIWr7Us2ZqnMQSOVDRnPHx5wvQBSC2GjA1+1fiaZWvI0y6UIEdOnFoY/IxUe0@alsa-project.org
X-Gm-Message-State: APuU4Z/XwFrtLCnBUczvDJs3PJmFZ3cKJn2Sh2UP4v/oTeHmHHiE91oX
	4hDYpqMYK/ngeC9ztpnDApO3MMofsovg3rNpPN/5LiE7KLr85vM9Of3i5pZVl6ZkErDI0KHuxtf
	NQOaAjbuqed9hXnXq042UO+MU1+dg1Mye3MOvJQ5+a/3ZWSZoBVhG4h/IVkQ+qjduNw==
X-Gm-Gg: AZFdTZeQ8ot1/jU0lrRjQC//gabRBaOKA15UmYh7UI0C3lx8nLLoft+gxgWODutpmaR
	ad4mNQqA/4lIVM8shC0JI1j9gpJ4vIvR0VjlT/uzpCdwshNtePwuMnhB1bgtzbaUuh7NI1ztjrk
	7AoXFF7c4gr90cqYeuuc6ei8aAERsuR5huX9Q6Co5kCXR3vWF126isgasHSspEgXD7PkBRjyeeC
	Er8pZhBFCqImenY2UXNjWDVXM64YLRHxteSjMwZ9kSGULe6MgFfShUronP9A+8HMdl/cDp1y6Xq
	a4HOGj2wYMTAYWXaT0VcIZ1RE3RbqwFZrvY7tSVF0nQ8BXEepCDULSBagIchvoHfbDV2bpDZwi1
	6keY65ienEWopp8dsF1P0NrJ9FHyZ6B2zyFP7gWFrUxfN+dgn8CenYTXlzlZuRurr
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id
 af79cd13be357-949bab13596mr6897444785a.41.1796073791934;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id
 af79cd13be357-949bab13596mr6897438785a.41.1796073791395;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Mon, 30 Nov 2026 21:22:35 +0000
Message-ID: <20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3XUcR+h0xlxJ
 rnxlgLhwBqw2913tmsOI0CawpVX03OrQXKaV3INZulsEPc/hxbWlHBrF/8kGr5l55WV9bk8M4ZG
 uDGMurSw4uZlI58fScDefvyt37jzzBY=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0de940 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=t7f8eNB_dtoVRbBvnb4A:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+sKJoLCqCocg
 UxdTWthFiEiN27JsTBhvxNgLNk+W/UDlhSv8ZKZBcIV6kNspyiW2Mg5WghHo+wnxGDlJ3MiSxTB
 6ofS1TtIE2Qu/glE6Ama/g/6QAt/cD/L/XkLLGqpkymZ/XmliCiSSzB/TNpb+00HJiFxRbxlqbd
 oD/Sau+9t8i8RXoMfM2xIuSlnK11tj1Xb/y4YfaA13LDsqRa72+CbEygII6lZSeLu5JJrQTWNX5
 GxfnOgV4Oqk3tIbXKsszNE5wWpbRHuUggjLhXgkrxCCIrzP9qjjQ80sfEFJdZEgvPPpEK0j+u8d
 QHWEets6zFRho5Zap5h6An75sOi3+i6LwAKj/OKwiWQykW6ZSmZV0rfdRoYGRN5F1hBCmldM1kY
 Sxk0pmtzcmtU8Sg1OkH1LEqeSE2YeC4iI/fzXmXTPnXbpIG9fMaghRmjspXAfjAmdJckilOvXQA
 pX+/tVdsYonEWtI/WoQ==
X-Proofpoint-GUID: vNHBGYCV5kGx9BbTZdEkXfvnrpJC_oEn
X-Proofpoint-ORIG-GUID: vNHBGYCV5kGx9BbTZdEkXfvnrpJC_oEn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 2J4BJUTAC44KTK2DU6HF5I2MO56WOS6V
X-Message-ID-Hash: 2J4BJUTAC44KTK2DU6HF5I2MO56WOS6V
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:36 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2J4BJUTAC44KTK2DU6HF5I2MO56WOS6V/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

