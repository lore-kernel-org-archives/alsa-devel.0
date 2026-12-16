Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3691A606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UNmiG9u6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KD4tOrqT
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 94FD2602B8;
	Wed, 16 Dec 2026 18:07:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 94FD2602B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440844;
	bh=5u1u/2VsFQwptgDO9flL6VktEi5od+RilRjmsxZAzG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=UNmiG9u6kO0CIO2j2a4bCz1hoW+RBGiihrL8OBZYCIS3Gov2Kuj2+qUud3Y56Lqk/
	 Z8Yrb4ovqX7GX+Ac03ErfAKVXbLW9fKQsbDkzt7zk9ENalNJG9VZJ8YYqw0ZZbXa1w
	 3fpsiDlQ4GXyvCbEXS9R0cAISS8N6rGn5QdtPc3A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ACB13F89787; Wed, 16 Dec 2026 18:03:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 96C9DF8080E;
	Wed, 16 Dec 2026 18:03:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73847F806A0; Wed, 16 Dec 2026 09:04:00 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408239;
	b=gHGDaejYmsL/ZK2VGEdZETJdPKLTeb6FezfBJ1OQ9NT685ruhCTdXId5xq0f/WAza+Sb
	 5xOsYuC/Wv39AdkmDVfrYrTwo0LiwNK/OaHLTm3TE4tblLi75Pwa1O8+J6y+Z8+GF1qOD
	 4hEnjnAsyrEr5hI+VDBEB3jmdp7m6ASaHaCue8dhH/AndT9LVAsVDIf3h7QyRNHoNlFIo
	 COyrOfdLxVzn+treuYInmASMOqTWySBJzDW9WEfJyrjoZYujQr/HCvcDnN43HU9T+TtAO
	 UZUuIpL758Sf7dqEFgkue3b8XygSoOy57ctdBo4/cGM0XYLFHrn83jM0n4niEY7YyMA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408239;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=5u1u/2VsFQwptgDO9flL6VktEi5od+RilRjmsxZAzG4=;
	b=hEb7Zz/rVAHquKpkpr9KQOUL0uwV6CNXQjr0oqzOjOQNe0H6BZH2Tb/SMLsW8qSx2xv6
	 PNKtGdIvYUkxatwjejNrXwisKiN4M336WH2wy/ioW3UYO2dwCaR+ol4uSH/6EFqhtteMo
	 or7E0mOxk1BAth5Ve+3Xfxq2ay6DXPHxT4f9fr136kGnndQ6qJkH0JCHM88q7dmQbSHUO
	 EmH9DTRE4PxDilyIh/dDK/1tFQoryzXAe4R14VC4ci5EnD4tvgmYcOLDm5tj0EM4FvE33
	 uhb2tBpHHk8VoBvALhfLXY7Cm1RRUx8fNS0LoypDhysYfP2OSA8BvMA/vhpJpmB7Mdw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KD4tOrqT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 22FB9F806A1
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 22FB9F806A1
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KD4tOrqT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7dKGw1573645
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dT4SmGJP6lQ
	hJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=; b=Y7dRATo7zSplzlLYQwM1IlMducz
	JhAO3FK7qdvF2cu6V73urz1zW8X7P2hzSpX3IXnVs+b05NdLBIc8P9wX4j0TSNLJ
	zPCQanaVdM37sXNJCMskE0VrPwCruenRaFRCsS1mCFMohSdtMgeKS/GgSOvSSkET
	cemJT3kV825/wuNOD1qGCNdzMcoZUvt6oK13f55HZvtyeHrSfVFWfsGu+wWxb4wd
	kgU/UNGSSkMdbuA0chzIQJg8ePTuENJ5KQ1CGD+QxUZBr9nsqKMGTfwQxkvuYovC
	VtZ36MTE9IoAQXKxuSlsqqrq2caULT48yCk8h20c8Jdu+5Aec+s6Q67RIcA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:56 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-98a829c43f3so352216241.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408236; x=1798013036;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
        b=KD4tOrqTNds5acyNE06OxNgOs2I2IT0dSTNoNJrY/A9b5eBY/Kzv9sFAnLz+BKPgFP
         Cv/o9SqAjG1O+VxJWs2H3h5Nt9xeWYJ1bZ3r2XXWpGswMkkBa3AB1EN8dQ4NW3KagWB9
         PE7QNENj/Lz/EEAM4lcdGpjwsfp1dV+6PAApLMOUkDNP+Ev1Vc953hOXRDUb3KItlDxp
         cVuyvMw/OqzKmn2jHl+1f8eKgJ/Jk5OvckP6HauTFP6jHOsxZhEpEYdUrfbgSK38SFXL
         47VY1wcNNHrTzc4Utv67BuOBQKUbGrLsLW02FfDAO3Bo91adpecthX04hqmJsy8X3kei
         tJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408236; x=1798013036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
        b=1pTWy7ogF1PdJS0hF1heF91i2lqWpaqmHqP7zCrEmwqRy4q0rhOJAU2QGtHc2XXXVY
         NEJrXa5IjRE1RH/sCTMVkJHT7U42f1LEdaIlBfgvaBOuYvsrmnnWzQrtXUg/00CP1cSf
         kTZlTMJQcFyqfLT3FWixR2pNhR1+p8rCh/uqG5TsTcNuCAnZBwRIxKGDDYdnEiXh+3Mn
         S4awsBkpvkWptDDkOwhmdQ1uoYu+74CnLb37o9NMy9y5B+Y2RoonnsFMbNd2u/s4pVp8
         rCC3t7uumx4W72Xb0FAgHd4+ISkCzA0+I5NxIk9wxHrAlZWo1+oalSvLeL49C2XMxyrA
         nIhA==
X-Forwarded-Encrypted: i=1;
 AL+hErEDXoKFGnQulwxUrIVmoeK7dQNHAHjTizhBkz3WqWR4nmTTin7gE9sv4WAgcLUqntaIgNOabxDmWkm7@alsa-project.org
X-Gm-Message-State: AB4q+uEmjRwf0t3rVOJbrbNXsufYrL8DP4P59M9zyiZzCcstA5PBihWE
	kEIXYitNiR0RPlecVDLC87Ug2jT0ot2n9GSnG1L7i+LfGVDmfWODhVic73X5OweSeuNsDfrUYO+
	SSGYAC4BLOBneLaHdTHw0WRqiZ4xHrSalx14Tk8v/xxKzHD1PlvCuwDUVCfWkzNIakA==
X-Gm-Gg: AZFdTZc/8mkS4KaWhLTJobtj/LciRWjrkH2ftnhJaDBD62f1hZFyoTWhPsddNwtxcxx
	mvW86SHBOoxnSGOt6VSbrWEsgTEFIM1ALzbTGeSkMEpZL54Zn5MeelXNMKSdW+VtGBFD9+4p+Sp
	6/i6GONhIOwUhkhnK0PTpWB0TF//xyvsMIzhZqy3x3tvbH9AjPJijhCvkx/3rpkhdN3UKiMe564
	+qdlRsMSgQMxgyleaqpSt7XTLpv+9BVl9FCUIEPLbdG6U1ZEN54dipNlsKJuOtqrW4eRGi7Pymb
	uCYJynfjb5zi6LW+KdKkYyjFmUirpHzQqIGOom9eeIvReztp0X5je+3WOXUgwgzjGS6hpdNP4yB
	uBA9edKYdVjM78+UtFu9qmhTcb9lT7xlNkCIy+TPeWYHHvaWcqUUggTjjn/DUp09ry3kJG+1JPF
	s=
X-Received: by 2002:a05:6102:374f:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7dbd2520aa0mr604498137.6.1797408235903;
        Wed, 16 Dec 2026 00:03:55 -0800 (PST)
X-Received: by 2002:a05:6102:374f:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7dbd2520aa0mr604471137.6.1797408235271;
        Wed, 16 Dec 2026 00:03:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:54 -0800 (PST)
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
Subject: [PATCH v6 08/25] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Wed, 16 Dec 2026 08:03:06 +0000
Message-ID: <20261216080323.19893-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245ec cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oWCxSNl6vTUgLWVSTv0A:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: _e9bV3LPrKpbSE-MyAvPOEb_25PQRfXW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/weNPGhPDIuu
 UN/xKLVZDS9O7Ezhiie6FEwV4oJJpRbRELRGdsOoo++ZM4XcwBqy76+Gdpy0aGty0zsDFMSRG4y
 HUh9alQrcy5Pe73gLungbZrWekwKjkc=
X-Proofpoint-ORIG-GUID: _e9bV3LPrKpbSE-MyAvPOEb_25PQRfXW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5XsA9xGnV4ta
 n1V+cA06ycSZ2iC+U2FfgRiMTcCKSus3mswgLbmP8Q0OeObB2NZ5k/7mQ4kLiwcVPd8N6NxXeo2
 W04ZS5Yc/OSfoldofK8ltG7xtm5chmzSQrkVu5SXqmiy/ad3ZGqznfn0UySYkoLuxi0Qg5qr3sM
 6PHFHdVcQwuY12k+O9yH1kZVWPzkpW767yiR6+XorqGYRphH8vtm5eDfj/0W30MMKkfQ4J3T1jm
 OWyyhQdFjcAfaveKHa9ol0+zyspdBKi4L5p3M/t7DmdL4/y3MXSdTt4vQFaUbOYtr8RX/MJ+4KI
 gK+1RbFtpfPNQIEVF788TnyOiHTz8SPRZKIxTQH6jsGjLeaPUXnKmA7F6SUtm3YSU09BDFBei1D
 aXLkZ5BozH3KWkIjcbtu2zyFJBVTvMiaVgtaM/372UvD9OeYCudHd4vq2lj6MBQsnjaAr4OSwlz
 xfiJQWOXOgcfhet5orQ==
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
Message-ID-Hash: LTXFYNWJKBMLCFKXRT2JDIKTO436JOIN
X-Message-ID-Hash: LTXFYNWJKBMLCFKXRT2JDIKTO436JOIN
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:18 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LTXFYNWJKBMLCFKXRT2JDIKTO436JOIN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa883x.c | 80 +++++++++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..f901ef0f26ba 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,15 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	return sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1350,29 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	/* No slave attach if userspace has disabled the VISENSE mixer */
+	if (!wsa883x->port_enable[WSA883X_PORT_VISENSE])
+		return 0;
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1382,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1404,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1417,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1448,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1476,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 2,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1702,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

