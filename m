Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4734606A32C
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=cjqktGh7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BgbWMzT+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRDWkqeE
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 141D160358;
	Fri,  4 Dec 2026 20:45:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 141D160358
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413528;
	bh=0RIc8fHWji3r9l3+AiXHN0WjyGqxczOcgRvBUOluALU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=cjqktGh74uBtZBd9lrTPcu3qnRoQI5d92m7gM2/0oKiF+TTukTVUy+SokNtXnO57V
	 Uj8DD/MLGqhk2LmoU+Uqxsm3Rds5eTW6Vbi3Y6NFMexdxe+LCAfamDbGlhTwVDqiYX
	 Z642pwzn/Sr2ZQMIFCzcYp6YwYoXs3wURfijZfK4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 01FC6F8063D; Fri,  4 Dec 2026 20:41:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8C3AFF8067F;
	Fri,  4 Dec 2026 20:41:43 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8B990F805EF; Fri,  4 Dec 2026 12:31:44 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383902;
	b=pbnkF0YnbDrAg5v0jJ/Y3e1PzdCeRm5a81ORmFIIQ5hpqKQ+BpooIJk9fO/fxFh+jxy+
	 +u2S9BsYUjmMBTHwr1/d62IogUee1BJ5qwJI1nAAki4MsvhxQQqeD13v6Ex2iORFBMZ+T
	 n9QdBgRB4QKMKF0vOXxW8cS23jbb2ktcffKjqRtaPHA/8pA/U04QXHRran0b2Id2C57ln
	 JmFjCGpxKotuOCNvXCcfO8UR2ffxb7XzJTBQ5ytarmf4n4CQycT1QObELBh2/93nCCPGa
	 JEIydTKYYg6PTDW8gdY5ICIZ4FqXAPSm5ZRB+WNQuC3SWG0YFbuJ/qXoCHl5x/tj7uw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383902;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=0RIc8fHWji3r9l3+AiXHN0WjyGqxczOcgRvBUOluALU=;
	b=X9X+sMoMNT4SfMtIVa4rH6m843b1+3nW4VvsfmKWMUO9KpvJCOlZC+6WjVsjJ6eJ3xwf
	 EyYElg159BFaEzeIF5HT4vH98WILhBiG9FK7fHJg+hqZw8omeTSRl24pgKAwnJX/b3bMd
	 4f8uo17gQezkNiwgBgVPgRSsA37FpQGzdJkxbQhJcTe58TrpX274FbYJZM4082e16Pyw+
	 ofqNU4G9B6E5G07Fa2YvdMJiLnVKucpIeg+g432hhL3AXTT1hf6XZaiKAZUnrayNc23IW
	 Q3mEZHZQoq/0hDcQqzQpiusodGNtquZe/KRdNATDRO5EzxjQ2Bb/dPhsuCDD8KlGdbA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BgbWMzT+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YRDWkqeE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A98D3F805C9
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A98D3F805C9
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BgbWMzT+;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YRDWkqeE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BICTY2861518
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YnYFJIo5vQ0
	kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=; b=BgbWMzT+U8qBo/IWh3LAVNpW3eC
	7Z0N3FjfeW+j8uc5hLPg2x9E5WFtTY7h0X89Unii8gCUx096COX5jsj6pU2SucSb
	XZICjebtB9d8sRFSzH0uVaXTO4xCp6OnshvdJHvgKSiXDI+5PhEqWUFfCZAqKZmd
	UAatvJ3tn0AZeYwHUedZvEZwOugY40x0WHpx+6I7OFLvTTJRtyPg1ptiAfMiSUnT
	rwoHyYBU4dSi0LXVh+1PSKKxCvXDYnekGzrWMamkfOPC+2CKKhzMTvIyi13nRKUq
	4+pMwbYukWpBqUnlYSpRQEBQDpFqOU5VfGRBauMSL878QBfL+qi2cP+09sA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a37bdbae0so112100885a.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383898; x=1796988698;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnYFJIo5vQ0kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=;
        b=YRDWkqeEg671M4kbM0KJoPlSw+j0s5/d5z+xO9XfU3DGZ96EBPkoyIYLGAWrmxK07f
         UyPeTF7XTe3ez3Ffszg1ydd4TlyyjMRdcEwwkX4bARhrar2fj0VYY/cu7PoUKodlyxti
         vX9FKHYjB+8R5dUMlD8y4yqPjm8T2reu1uFWgSRzl0yr4RIJOFWe5uCiqaRY4/jQrL9T
         KP120kNcYhtRhHstOOmg3uBDhQyoxnf8vx/nUSeu70HgzmOuDmPJCIjQQZLxwFdF1vEv
         a1UlReXpzcrFiyyV/sh5dikChCDCLBfax8g3IsGiWrmMctY0IJvU/RPMPS7s0xSQ9Aqi
         aqpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383898; x=1796988698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnYFJIo5vQ0kGvcGfwMvf4YsSo5pcGbUzk/LWhfTJag=;
        b=PE/lQewbXulK2D8Meudx2u56iSo7elV6+UlZOjSrKAuIEwBcUH/bagS9mvcpROQl2L
         g41e+gCby2sA6+PkFLh9KQbB3iKTGJ+o5dJQibUM7FJJz85r9E9JG+MymrledUqkgZt2
         ohO9n71atDeLKrNcHkwGu0NlQ0cgJNS7dtXnsZI3jFXPmkl9N12ao6Z6lIpHOiPevKEe
         QMpgUcy8V7Tt1vsEwHlhiNtVRQ9h2pgIwyHgfFPWMk03pBTmD9iGC+mo+0PzTlVOL2Ow
         60EMsBJustVcbwOCcoonmtb2soBcPtZKD3ECgO8rinpNKiLJG4sS4/Q+XQX9dUwqT5Gz
         eCbg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2lcdTJVwHWeCsffkARox2+rH8dE9GMw4WDN23m4vFN80udc4bYk6KgMo5y5np5AQpPS9/VyK3RZhh@alsa-project.org
X-Gm-Message-State: APuU4Z8LkxYDkzoXI15kfEkdgJjjGopNkEkNu24tjsS8vIZ3etDIr7CD
	DJk+GFjPKl6hge4lQnpjua0tTfxkOyLBrPSX0sqRbaBTHwj4n7pwmcI8RMFgN5ipOXlbgWAypEO
	mkBGIkGRIbPlNNa1RiZyyjNEF4c8VHR7w5f1lkuKglbiGXLd59/a+fa5FR9a+QUQB5g==
X-Gm-Gg: AZFdTZdV/emOfp6cU2HybLRptiCrjksKocKZjpW8OZf/L12hMZWE05bnB5IfKXUTyoF
	s3qoCphLxMBs5cMVYPfm+L3IJ0zj+xwlFQg0ucWgbyoZFtfrKi+ODl1Qmm7g8Cz/eJ5YTgzh2IP
	zTGtU6hgfcnBN+ctMZUIRFAOzs4Nv3FtzPHPbb9Nrp1PcK5LV1viLExfeAO1QysiyATzmc61CVO
	6hbU0i3vU5eaMmrzOBvrajfA8jLDEA8JK5/ZNYiZIQhe/IKvRd4iyVoyT2gu+mYnYwANbTfvqvj
	eBJhrR4uZm/P6PpGbUFfw6GfRBSWDxBQI1hFh8yckLUoY3cJGHzkoAHNL/fpCd5Q2CrPnouzI5w
	6NrL9CdWtNnDnFnLQgfSFUahxmQgMmNCIBbfSTjdI3LhrCgvLpEIMlPBcVMhCvqUG
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id
 af79cd13be357-94a827e24b0mr235843285a.14.1796383898127;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id
 af79cd13be357-94a827e24b0mr235837085a.14.1796383897451;
        Fri, 04 Dec 2026 03:31:37 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:36 -0800 (PST)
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
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 10/24] ASoC: qcom: audioreach: run VI module in calibration
 mode with per-speaker events
Date: Fri,  4 Dec 2026 11:30:46 +0000
Message-ID: <20261204113101.1141644-11-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a49a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=O7Z6kjxyvqRgGoLCF3sA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0ZbpGt8OoXLh
 EONwbzUI973/IutwpsOSbvjcNmzDtUqLgJbMdSAv9j26cz0RXz3BVmt8Y7tWqwjUoJS1aJ5JmHG
 sc+e4wcw8rOuw6i2H4SJkVt3TavFelw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwIt/0C6Jnruw
 OcEy0sZlW1pBA6o3asdZIYr5DC7A3P7nGWL4XV0CibGmYxBUR2A3UEexusJLDO403xmKjIcHGp9
 icndJTsTK2NQ+LHvUgBig9a2Qo9tRlwOwvRU/1OqQzdrYWFQw/f3vxbeJG02OUZwo/141+880Ee
 Ft7U57oLLUi7NJ04dCBLf50fSTPQohx11zTeEMQqz1zaiI1Piqa6TE+U1W4t409cFhxK5covOLY
 GzmIO3xpLIUOBBah6SZtC6bCRphruMPtTxQsK61zYAXpvBXPFKCDlB0alOK/JTfN5SmCDAWCzUC
 2bVBvrWtwS5aS1EjRXKAqWrWajFlNLtJT68cCWnWRjYokanbRR3xtOzIwYWTnqoPvFe4B2NZs31
 6FIMXolWL+XBXESwW0joBECq3LI+fji+zhfMC/yUir20X0NfApDyBLXedYfJF7EJr6rcgzbEKAO
 Rw8jMdiiAwvnSzdq4SQ==
X-Proofpoint-GUID: 5RHcqxVQk0XSLXqZxDI1MK4VswLAuzNO
X-Proofpoint-ORIG-GUID: 5RHcqxVQk0XSLXqZxDI1MK4VswLAuzNO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GHUTLXPSLMTKBS4HKGGLULN65VPHTJW4
X-Message-ID-Hash: GHUTLXPSLMTKBS4HKGGLULN65VPHTJW4
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:19 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GHUTLXPSLMTKBS4HKGGLULN65VPHTJW4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Put the speaker protection and VI modules in calibration mode, number
the V/I channel pairs consecutively (the VI capture packs one pair per
speaker without gaps), and support up to MAX_SP_VI_SPEAKERS (4) speakers
to cover laptops with four WSAs.

Register for EVENT_ID_VI_PER_SPKR_CALIBRATION on the VI module so each
speaker's state and measured resistance are reported on their own, and
dispatch the event from q6apm's graph callback into
audioreach_vi_calibration_event(). The initial handler just logs each
event at debug level; later patches add result caching and a userspace
trigger on top.

The module event registration is scoped to the graph: the DSP releases
it automatically when the graph is closed on stream close, so no explicit
unregister is needed on the driver side.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c        | 20 +++----
 sound/soc/qcom/qdsp6/audioreach.c | 90 ++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/audioreach.h | 57 ++++++++++++++++++++
 sound/soc/qcom/qdsp6/q6apm.c      | 26 +++++++++
 4 files changed, 165 insertions(+), 28 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index e5813ed139b3..d0a00aced220 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -1933,10 +1933,6 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
-	/* OTP trims read back as zero until the codec is initialised. */
-	if (!wsa884x->hw_init)
-		return -EAGAIN;
-
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
@@ -2071,7 +2067,15 @@ static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
 	long mdeg;
 	int ret;
 
-	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
 	ret = wsa884x_get_temp(wsa884x, &mdeg);
 	if (ret == -EAGAIN) {
 		*temp_mdeg = THERMAL_TEMP_INVALID;
@@ -2084,10 +2088,6 @@ static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
 	return 0;
 }
 
-static const struct thermal_zone_params wsa884x_tzp = {
-	.no_hwmon = true,
-};
-
 static struct thermal_zone_device_ops wsa884x_tz_ops = {
 	.get_temp = wsa884x_tz_get_temp,
 };
@@ -2246,7 +2246,7 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 		tz = thermal_tripless_zone_device_register(tz_name,
 							   wsa884x,
 							   &wsa884x_tz_ops,
-							   &wsa884x_tzp);
+							   NULL);
 		if (IS_ERR(tz)) {
 			dev_warn(dev,
 				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index f66d3ff68a44..c7444f8598c8 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1436,6 +1436,22 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+void audioreach_vi_calibration_event(struct device *dev,
+				     const struct event_id_vi_per_spkr_calibration *cali,
+				     u32 num_ch)
+{
+	unsigned int i;
+
+	/* A payload with no entries gives no new information */
+	if (!num_ch)
+		return;
+
+	/* Raised every frame; keep the per-event log at debug level */
+	for (i = 0; i < num_ch; i++)
+		dev_dbg(dev, "VI calibration channel %u: state %u\n",
+			i, cali->cali_param[i].state);
+}
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
 					 uint32_t operation_mode)
@@ -1444,6 +1460,35 @@ static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 operation_mode);
 }
 
+static int audioreach_register_events(struct q6apm_graph *graph,
+				      const struct audioreach_module *module)
+{
+	struct apm_module_register_events *payload;
+	struct gpr_pkt *pkt;
+	int rc, payload_size;
+	void *p;
+
+	/* No event config payload, the packet is zeroed on allocation */
+	payload_size = ALIGN(sizeof(struct apm_module_register_events), 8);
+	pkt = audioreach_alloc_cmd_pkt(payload_size, APM_CMD_REGISTER_MODULE_EVENTS,
+				       0, graph->port->id, module->instance_id);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+	payload = p;
+	payload->module_instance_id = module->instance_id;
+	payload->event_id = EVENT_ID_VI_PER_SPKR_CALIBRATION;
+	payload->is_register = 1;
+
+	rc = audioreach_graph_send_cmd_sync(graph, pkt, 0);
+
+	kfree(pkt);
+
+	return rc;
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1454,18 +1499,30 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	struct apm_module_sp_vi_ex_mode_cfg *ex_cfg;
 	int op_sz, cm_sz, ex_sz;
 	struct apm_module_param_data *param_data;
-	int rc, i, payload_size, j;
+	int rc, i, j, payload_size;
 	struct gpr_pkt *pkt;
+	u32 num_speakers;
 	void *p;
 
-	if (num_channels > 2) {
+	if (num_channels > MAX_SP_VI_SPEAKERS) {
 		dev_err(graph->dev, "Error: Invalid channels (%d)!\n", num_channels);
 		return -EINVAL;
 	}
 
-	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_channels);
+	/* One 32-bit V/I word per speaker, so channels == speakers */
+	num_speakers = num_channels;
+	if (!num_speakers) {
+		dev_err(graph->dev, "Error: VI needs at least one channel\n");
+		return -EINVAL;
+	}
+
+	rc = audioreach_register_events(graph, module);
+	if (rc)
+		return rc;
+
+	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
-	cm_sz = APM_SP_VI_CH_MAP_CFG_PSIZE(num_channels * 2);
+	cm_sz = APM_SP_VI_CH_MAP_CFG_PSIZE(num_speakers * 2);
 	ex_sz = APM_SP_VI_EX_MODE_CFG_PSIZE;
 
 	payload_size = op_sz + cm_sz + ex_sz;
@@ -1483,8 +1540,9 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	param_data->param_id = PARAM_ID_SP_VI_OP_MODE_CFG;
 	param_data->param_size = op_sz - APM_MODULE_PARAM_DATA_SIZE;
 
-	op_cfg->cfg.num_channels = num_channels;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_NORMAL;
+	/* The DSP calls this field num_speakers for the VI module */
+	op_cfg->cfg.num_channels = num_speakers;
+	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1494,20 +1552,15 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	param_data->param_id = PARAM_ID_SP_VI_CHANNEL_MAP_CFG;
 	param_data->param_size = cm_sz - APM_MODULE_PARAM_DATA_SIZE;
 
-	cm_cfg->cfg.num_channels = num_channels * 2;
-	/* Convert the physical mapping to a logical mapping of the channels */
-	for (i = 0, j = 0; i < PCM_MAX_NUM_CHANNEL && j < num_channels; i++) {
+	cm_cfg->cfg.num_channels = num_speakers * 2;
+	/* Number the V/I pairs consecutively, the capture has no gaps */
+	for (i = 0, j = 0; i < PCM_MAX_NUM_CHANNEL && j < num_speakers; i++) {
 		if (!mcfg->channel_map[i])
 			continue;
-		/*
-		 * Map speakers into Vsense and then Isense of each channel.
-		 * E.g. for PCM_CHANNEL_FL and PCM_CHANNEL_FR to:
-		 * [1, 2, 3, 4]
-		 */
-		cm_cfg->cfg.channel_mapping[2 * j] = (mcfg->channel_map[i] - 1) * 2 + 1;
-		cm_cfg->cfg.channel_mapping[2 * j + 1] = (mcfg->channel_map[i] - 1) * 2 + 2;
 
-		++j;
+		cm_cfg->cfg.channel_mapping[2 * j] = 2 * j + 1;
+		cm_cfg->cfg.channel_mapping[2 * j + 1] = 2 * j + 2;
+		j++;
 	}
 
 	p += cm_sz;
@@ -1581,7 +1634,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_NORMAL);
+						   PARAM_ID_SP_OP_MODE_CALIBRATION);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
@@ -1590,6 +1643,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
+
 		break;
 	case MODULE_ID_AUDIO_IF_SOURCE:
 	case MODULE_ID_AUDIO_IF_SINK:
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index ea8679e41488..062727d09612 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -697,6 +697,8 @@ struct param_id_sp_op_mode {
 
 /* Speaker Protection VI */
 
+#define MAX_SP_VI_SPEAKERS			4
+
 #define PARAM_ID_SP_VI_OP_MODE_CFG		0x080011f4
 #define PARAM_ID_SP_VI_OP_MODE_NORMAL		0
 #define PARAM_ID_SP_VI_OP_MODE_CALIBRATION	1
@@ -721,6 +723,58 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+/* VI per-speaker calibration event, raised every frame in calibration mode */
+#define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
+
+/**
+ * enum vi_calibration_state - Calibration state of one speaker
+ * @VI_CALIBRATION_STATE_INCORRECT_OP_MODE: Not in calibration operation mode
+ * @VI_CALIBRATION_STATE_INACTIVE: Port not started
+ * @VI_CALIBRATION_STATE_WARMUP: Warming up
+ * @VI_CALIBRATION_STATE_INPROGRESS: Calibration running
+ * @VI_CALIBRATION_STATE_SUCCESS: R0/T0 within range
+ * @VI_CALIBRATION_STATE_FAILED: R0/T0 out of range
+ * @VI_CALIBRATION_STATE_WAIT_FOR_VI: Waiting for the V/I level to rise
+ * @VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT: Gave up waiting for the V/I level
+ * @VI_CALIBRATION_STATE_LOW_VI: V/I level fell below the threshold mid-run
+ *
+ * Reported by struct vi_per_spkr_calib_param.state. The DSP chooses these
+ * values, so they are fixed and must not be renumbered.
+ */
+enum vi_calibration_state {
+	VI_CALIBRATION_STATE_INCORRECT_OP_MODE	= 0,
+	VI_CALIBRATION_STATE_INACTIVE		= 1,
+	VI_CALIBRATION_STATE_WARMUP		= 2,
+	VI_CALIBRATION_STATE_INPROGRESS		= 3,
+	VI_CALIBRATION_STATE_SUCCESS		= 4,
+	VI_CALIBRATION_STATE_FAILED		= 5,
+	VI_CALIBRATION_STATE_WAIT_FOR_VI	= 6,
+	VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT	= 7,
+	VI_CALIBRATION_STATE_LOW_VI		= 8,
+};
+
+/**
+ * struct vi_per_spkr_calib_param - Per-speaker calibration result
+ * @state: Calibration state of this speaker.
+ * @r0_cali_q24: Measured DC resistance in ohms, Q24. Filled in regardless of
+ *		 @state, so it is meaningful for both VI_CALIBRATION_STATE_SUCCESS
+ *		 and VI_CALIBRATION_STATE_FAILED.
+ */
+struct vi_per_spkr_calib_param {
+	uint32_t state;
+	int32_t r0_cali_q24;
+} __packed;
+
+/**
+ * struct event_id_vi_per_spkr_calibration - Per-speaker VI calibration result
+ * @num_ch: Number of speakers the result covers.
+ * @cali_param: Per-speaker calibration state and measured resistance.
+ */
+struct event_id_vi_per_spkr_calibration {
+	uint32_t num_ch;
+	struct vi_per_spkr_calib_param cali_param[];
+} __packed;
+
 #define PARAM_ID_SAL_OUTPUT_CFG			0x08001016
 struct param_id_sal_output_config {
 	uint32_t bits_per_sample;
@@ -1059,6 +1113,9 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+void audioreach_vi_calibration_event(struct device *dev,
+				     const struct event_id_vi_per_spkr_calibration *cali,
+				     u32 num_ch);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 968fb7898aa4..c410e2f6e6a3 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -562,6 +562,29 @@ int q6apm_get_hw_pointer(struct q6apm_graph *graph, int dir)
 }
 EXPORT_SYMBOL_GPL(q6apm_get_hw_pointer);
 
+static void q6apm_vi_calibration_event(struct device *dev,
+				       const struct apm_module_event *event,
+				       int payload_size)
+{
+	const struct event_id_vi_per_spkr_calibration *cali;
+	u32 num_ch;
+
+	if (payload_size < 0 || payload_size < (int)(sizeof(*event) + sizeof(*cali))) {
+		dev_err(dev, "VI calibration event truncated (%d bytes)\n",
+			payload_size);
+		return;
+	}
+
+	cali = (const struct event_id_vi_per_spkr_calibration *)(event + 1);
+
+	/* Bound the array by the received payload, not by num_ch alone */
+	num_ch = (payload_size - sizeof(*event) - sizeof(*cali)) / sizeof(cali->cali_param[0]);
+	num_ch = min_t(u32, cali->num_ch, num_ch);
+	num_ch = min_t(u32, num_ch, MAX_SP_VI_SPEAKERS);
+
+	audioreach_vi_calibration_event(dev, cali, num_ch);
+}
+
 static int graph_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 {
 	struct data_cmd_rsp_rd_sh_mem_ep_data_buffer_done_v2 *rd_done;
@@ -585,6 +608,9 @@ static int graph_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 			client_event = APM_CLIENT_EVENT_WATERMARK_EVENT;
 			graph->cb(client_event, hdr->token, data->payload, graph->priv);
 			break;
+		case EVENT_ID_VI_PER_SPKR_CALIBRATION:
+			q6apm_vi_calibration_event(dev, event, data->payload_size);
+			break;
 		}
 
 		break;
-- 
2.53.0

