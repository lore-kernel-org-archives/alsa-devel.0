Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD41E606A689
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Ud1vLAeO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=awZfuDr/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DHyLtodC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1FCC1603BA;
	Wed,  2 Dec 2026 11:45:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1FCC1603BA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208343;
	bh=9XCeMdaKgQtBz3kAqViBhmJe4YcpcrMD1vLa3/0RitQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Ud1vLAeOyIgf/bhG3AIgYXBaZUmhMoNR9l7Q1BIk3xz7cywUecbyE6ZnbPuJfRK98
	 uOKN8Df7j+QgJzcI+GIyqkEK0tkK9NVzVvm0ZbMiDJAptb9oeGlLVNMKR31Cr9rk4J
	 uXcm56VAHf71xJeWtDoIEHXu+J/pCSAlmdjq7sYk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3550AF8995A; Wed,  2 Dec 2026 11:36:13 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4BD3CF89952;
	Wed,  2 Dec 2026 11:36:13 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DC753F80557; Mon, 30 Nov 2026 22:23:29 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073808;
	b=CXECRZQNbJXFAzNOX3bHNWU/QYdxpvB2GTX8E+tucFuPMwNsUw+ysFKgDQp1Ad3vMbBv
	 DyVNW1VIggqYu1YonZxnugf/h/yVe4Wj4DS5m5gVQbkN2YvlVX3uHgkBI95TFeezfQrKr
	 nMwFJa0yepSDw8ju+l+C39ry+92v50xSFVjgcEzjGO/uIlQ7ViSIq0gwb3DlO7xt7dgeL
	 /uwZj46bK+elHxgyxADGaEEkPXisKy1124mq+H+hSqvx5O4DT4Joj1IUh4em/+/TiNg8n
	 8VPFTkhzAblhmb1IBEz/v+UtRJZFzD1pSvNQaONGjOHHm/YJ+t2L4NGFV0pEkIOp8hQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073808;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=9XCeMdaKgQtBz3kAqViBhmJe4YcpcrMD1vLa3/0RitQ=;
	b=aTTye6dLdd0rTSy/V3e30SVFXahzGV6h/OqUXp3A5Xb0u0XRf6g4v75yO9dn5XdA+GwZ
	 tbCrWaJwoLTMQGaGXJ5bnaEWbv+yB9S5K6DC78KLzCWcG6hLWDMS7BPZ4Oa6jJYqAP9nr
	 uBlMBl1NpH7Me/aw4rcL6sJpM8zjjPMgECC33udbdDxwJsGQA7chVKaVFQebBsTZqSpB0
	 rEiHrt/dCQrKVoUtkIWEaH/KD1Jq766sHVN61/9nZxmGPpNZf8jlLlac5P50+BdrgBEwN
	 hSpRhpHpKnZNk5sOanbg3TZvswQKPXCsJWC/tkjUgxjphyc4tPhWESg85KyhE6NbCGw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="awZfuDr/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DHyLtodC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 78666F805F3
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 78666F805F3
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=awZfuDr/;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DHyLtodC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQMFV3186535
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sHkeIm4RalR
	pZ4n87opkytrHR25vWnrE4cHamlKiGxU=; b=awZfuDr/l6rhnL/HiqbnshdxaTR
	5xJTUuSbZqDubEKkbxuq1CPwmgIa4ustiwKFquPZuIVDYYkK+FJ5C9XhKzQNBVvY
	hHH0sf00uLC1U9BE9bRw+QcbF7uEBP0CT3EoHRRG47k5tth/2q3dhuCbhaMuDUXW
	6hDNYADxadcHCd/r9s8DilB1vaL22QBCXGsjBBWwiUiCSa/TVjJb/V8YoCfV5TgN
	a4STzB3VACHkrRHtFwcoYB3L80hLfKBBoCILVnpgbtmItF3Mwh8lRgGtIhbl7z0I
	XBswv3KSCVrlVl0KjJbxA6eSMfYL6pKqY1hYmKDRAnpQr4Z33rsJ/1T26kA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9u8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94961ed97d6so1807696485a.1
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073804; x=1796678604;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=DHyLtodCFujfgF3+nSOlt0m0nakEsDlIkI+3K2pU5q5ifJeXKflU/J4fNZ8cAAY4kx
         5UKD9AREHieIlWxh48TaRFlC3npziKLclGYCskLgGfP4ivmm8bmccxv77JzdzpF5HYXu
         PwMrCS3mkDDvlrIPfWEayPnpAY9YQfeTDmMYX+XqxyfTNDBQZCTTGdsPn5aG+iEeEqSM
         3uh/VeSOdn3GGsj7JeYiY+czYk0F4nXejVM0S4oBVjwLsJ7NP13jWg5CNLd0FBJo87r2
         lq/sRiEQ+LV79U5ZDpK4zcloKpp5k+Ufoe8AudrL2IyLHPCyqIet9vx7vfohQcKhVr53
         c0Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073804; x=1796678604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=VzgEYO+cYX0OIdb/iA2F4F9ZgVq0zzo/PB9lKEGzOKd5yv0M13JwXKkPBljH4ojS1L
         OZWfy6iWFdWKvf/pSEIVTVHZsgXCzujkCd+ACBSwp7jx4h2y20YLufQ5rHawCk0a3r20
         yGGdEEFwtBk7L5+KVxoJthUz8xvPZFf0uqGohoq2b13Qi7ZupSLCEDujz1DmsSRpmVTG
         DOmtY77sfembu1FF2NrvLikF1LwGgXJJCjT+fLEOeAQqFmlpendw3LfS4b0NJUlaKFPE
         0kc/7l8ZdAIRDGqKkF/tfUcpW5HmCXic7LuChwgUHcg1rG/keCPID8wiLM6mXvVMftmU
         K4SQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHkbXMYEWND11YqNot/zhUFrcQ/6aUxOwN6c8BwSSPjL5HShLJ3a3qQsSvmwnpEaGnXqZjxltMP7MfZ@alsa-project.org
X-Gm-Message-State: APuU4Z9UhkAf12fQ1lZ5A35F6uWvf6OXzlLYmFiOzr3QrcewcOEVksFL
	2cUFRXymfHXDGDMJN2wfo8JwNb2k7H9psPJiKzZzGGE6/Kr0AeWZsZyR+NP71zdBfUN/u6/WlaF
	HKGs+ArB+AT19zLq8hlEjxR96WWtU6eSnsILAGjlVyTZonGVPpG95rFbzXRfSvo1d+A==
X-Gm-Gg: AZFdTZfNTMC27CiSXBC2nBjD3ZDrG0jaoa+wI0265h/BPk2Ix2gx4s9cw3xYky9/LQ/
	01S8Tj/xyglqH61hAnj5Sd3VAGQctdoYUwt9aKvYQg7GaofM4YW764GeBx65UWCNwtcfmh3qUQb
	9bJayvqszxpqgnnk1/GN/4Us+XWDNG94z0tiNO05tzw4xQ03L4lQYb6nREX96x41hz1dNkn6STq
	hZ0AMw0kGuSo2PaNIdvlCWKZJuOLquQXZkWw1HnL+8vLgUMjyHM4Vs4VB3RqFAw22fyTObTtEQw
	2BYLjrUjsoKNbmygrqnQkI3tObh3fmvKzId6Xh2ZtgWwCwl/hRafP7lZpr0ylIRwtU3ugjDaJSt
	tdKX48/FGQgjqdGwD7pU8yEkQadnHvoEH0M1AavhtYVhhEP342Huke18fsCCNoIz6
X-Received: by 2002:a05:620a:4610:b0:949:6b5e:33ee with SMTP id
 af79cd13be357-949b360efedmr6898419385a.31.1796073804338;
        Mon, 30 Nov 2026 13:23:24 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:949:6b5e:33ee with SMTP id
 af79cd13be357-949b360efedmr6898414285a.31.1796073803866;
        Mon, 30 Nov 2026 13:23:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:22 -0800 (PST)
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
        kernel test robot <lkp@intel.com>
Subject: [PATCH v3 08/24] ASoC: codecs: wsa884x: register the die temperature
 as a thermal zone
Date: Mon, 30 Nov 2026 21:22:42 +0000
Message-ID: <20261130212258.7376-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX85Oa/9dp9V66
 W6ir81+oxk200KZ/DvmfHyKjiiQnOz6u4C3AgoeXh/APoVAkD5lSdNr/DAZynhDdyrcId9mb9YT
 kLwGBOcVWdB9qDzto4YfulrsxZoj9XI=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de94d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: _9-SrNIaPSzPLrBZSpjESJfmmURR_-V0
X-Proofpoint-GUID: _9-SrNIaPSzPLrBZSpjESJfmmURR_-V0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXwspcRP0GaUbu
 irOpB5Enx4PmXtjEz0uQDKwKulm+xCCGawmbQKRL8zquivnt8wxmQ88sSdjYnZbzmzQqlduj/jF
 NATiI/SUj6L6KA+JimK5nXCNKpO62o7jhvgzvdxoZSoiKKsECJIegMuqaiRbltB075X/42JvwHm
 8iuRzof8Y0ojhSZYiJD6fX6uArFn1V1xjaJ1zUGunwrO7QmxRZcuA+w9sBp5Xus5/kecBsz0kAP
 AKKr5p/BDG4oi/ASRu9Opw9cQrXvmAlmn+w32y1i+Dy2pBWnpT/zuDf22Lf0WFfw4C+9nYLi+vG
 uNZ1tmV9Qn18a55G/1VUL7SPnsZEsMue4i3WRdH5MfPb1w+/LNYIgElrM/+/Jck966U0mX9HDDt
 phvZRT2KgBPmC20TaJpbijiNV1PZImltMz2d52wGmCGdprKCAWdD/IynYSN9zcyx7nfd5sN1X9A
 xhe9kiwP/w6q61PlDuw==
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
Message-ID-Hash: J3KI4X4ZINVR3QAQZOPDE77AHNJHIT6I
X-Message-ID-Hash: J3KI4X4ZINVR3QAQZOPDE77AHNJHIT6I
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:14 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/J3KI4X4ZINVR3QAQZOPDE77AHNJHIT6I/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Speaker protection pairs each speaker's calibrated resistance with the
amplifier die temperature (T0) at the time, but an in-kernel user has
no way to read that temperature.

Register a tripless thermal zone over the existing temperature read,
named "wsa-<bus id>-<unique id>" so a user holding the codec's device
can find it with thermal_zone_get_zone_by_name(). Until the codec is
initialised, and while the PA is on with nothing cached yet, return
-EAGAIN to hwmon and no valid temperature to the thermal zone, instead
of a plausible looking zero. -EAGAIN would make the thermal core re-read
the zone every 250 ms and keep the codec awake.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261124071812.oiRgQnHg-lkp@intel.com/
---
 sound/soc/codecs/wsa884x.c | 70 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 91aa004d7137..d0a00aced220 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -23,6 +23,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
+#include <linux/thermal.h>
 #include <sound/soc-dapm.h>
 #include <sound/soc.h>
 #include <sound/tlv.h>
@@ -1935,8 +1936,10 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
-		 * off. Report last cached data.
+		 * off. Report last cached data if we have one, -EAGAIN otherwise.
 		 */
+		if (!wsa884x->temperature)
+			return -EAGAIN;
 		*temp = wsa884x->temperature * 1000;
 		return 0;
 	}
@@ -2058,6 +2061,42 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
+	ret = wsa884x_get_temp(wsa884x, &mdeg);
+	if (ret == -EAGAIN) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+	if (ret)
+		return ret;
+
+	*temp_mdeg = (int)mdeg;
+	return 0;
+}
+
+static struct thermal_zone_device_ops wsa884x_tz_ops = {
+	.get_temp = wsa884x_tz_get_temp,
+};
+
+static void wsa884x_tz_unregister(void *data)
+{
+	thermal_zone_device_unregister(data);
+}
+
 static void wsa884x_reset_powerdown(void *data)
 {
 	struct wsa884x_priv *wsa884x = data;
@@ -2194,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		char tz_name[THERMAL_NAME_LENGTH];
+		struct thermal_zone_device *tz;
+
+		/*
+		 * Register after runtime PM is enabled, as the zone is read
+		 * right away. dev_name() is too long for a zone name.
+		 */
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  pdev->bus->id, pdev->id.unique_id);
+		tz = thermal_tripless_zone_device_register(tz_name,
+							   wsa884x,
+							   &wsa884x_tz_ops,
+							   NULL);
+		if (IS_ERR(tz)) {
+			dev_warn(dev,
+				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
+				 tz_name, PTR_ERR(tz));
+		} else {
+			ret = devm_add_action_or_reset(dev,
+						       wsa884x_tz_unregister,
+						       tz);
+			if (ret)
+				return ret;
+
+			thermal_zone_device_enable(tz);
+		}
+	}
+
 	return devm_snd_soc_register_component(dev,
 					       &wsa884x_component_drv,
 					       wsa884x_dais,
-- 
2.53.0

