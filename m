Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6AC606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RJ5s3EI0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crkDY8gb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 50F3760219;
	Wed,  9 Dec 2026 17:57:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 50F3760219
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835465;
	bh=Gg+qyTvF/rxQhvLpFTXNmMEvjgOQXOgnopzt6gfX9Us=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RJ5s3EI01yMk74sl9gjeA0vDFNMDFmS6jtQjqmeqifcJHEB2rZ+FXElGIHDpiRA5w
	 cVONY3q9ANaXdHOhj1jcC/ay4Dlws2MzdBlGhiFpNegrZIUZ40rZlLWEo0YRhan7Wj
	 YFAZrMlr9Tf5TF9UxKCgn5sIzeZjqNFvU4eDZU7o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AC931F806D4; Wed,  9 Dec 2026 17:56:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A2AA6F806D5;
	Wed,  9 Dec 2026 17:56:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E4F74F8051F; Tue,  8 Dec 2026 14:46:05 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796737561;
	b=Y/dT7OM5LT0z9R/qqrb4pnSWm1QL/sUpAI7gHlr0Kq+fiqhtefKxwYLWIWWgkdbdzX9T
	 T3vgbvqWLnTfDI2ZitqZL1qZxr4tgLjXKiPwT37qncs/HvT8O2SPvtd+nYek0pwoISPiz
	 2yO4ExPL1LptMgK3dw4TRyMEJd4ic/q0FmyyiBxMbOsKYvtRdH80cct6bSym6C5GwZANy
	 Gr2qHHk2ibjwrnJf6Fhd7R6AtP1XhF17NiZscGs/VSSL3IAQnfMTKpETNJXe68oQ1rjJc
	 l9wrfwu6bUgkWMbZqw0XSfo71pu6zcyAmSJywHcY7tpmdKWsV05dSzT9sRAx/LsxwTQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796737561;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=Gg+qyTvF/rxQhvLpFTXNmMEvjgOQXOgnopzt6gfX9Us=;
	b=c/EddI95C7FaqX3JeqW/xyzI5KBsnATjmV00YJsTOn+79cEQQ9/lCud+TWMAfYY+l7rl
	 oEbu++042Hqrw9ONp8TgHdhhqLqxnFAMEjdMLXhwkJggpCvAW2QSlmVQfqz2WVQkTYr0i
	 NbhC2baSgFBAK0yaMKpaJ9foHueIv20t+m3voJ2La3aaaavFoQw9q4MgUGEbZJcZ0eksb
	 MRmE1gDn78vX2W1YI6LukbKFifbVvRKldaJ8UrgDc4lNSQRKzdS8tZWUO1DIypurmsqI6
	 mlpK26I4Cf/btQ5v8563U9U42N7KasRu6/ClFD5El3ZpRZkSRa54GpTOoh33Y+OhIDA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=crkDY8gb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B25A7F80538
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 14:45:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B25A7F80538
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=crkDY8gb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8DAn8Y794147
	for <alsa-devel@alsa-project.org>; Tue, 8 Dec 2026 13:45:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bIOE68+ZjGn
	uXEUIswEJ/FAmyk++OeavXjAjceaXBfY=; b=HSjaR6lwYp+1DGDmMQo7ug4IPEf
	5vajTpGHntvRfOn6Ao7bvxvT7+M0SKUHnccgF/DzR5obLUKvn0mSne/MGa6DctGi
	XF3pgvirIoMpcSUp525qIISmNXCloX7z3/vxOBWAgcnYrYImj2JAqPGD0wxmuhSD
	T1MjhN2/13witHYMhDsW/QIz2XRxVRXGxTUUImLzjpa14Gsb537q7uLj66qptcwq
	GC5OEPFIAIqC0JEFoIOiSZDaOJd3TfZ/v0zw3cky6Kp+8uOLwLs6uOvLT+19IbaV
	EZtpu7V2+YO5V2ffhjdZR1YdF1oMTRDcY6pnLv8BMGRgrKAl3ZX2kC7NCpA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee89140v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 08 Dec 2026 13:45:57 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923b509141aso11719246d6.1
        for <alsa-devel@alsa-project.org>;
 Tue, 08 Dec 2026 05:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737557; x=1797342357;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
        b=crkDY8gbq2V4dVgm1EjAN3WyirGhYXlKmnoMQBBor2NYEZkyzElSVw+yIoUsQp0JiY
         bROz9qwTKG4LzzsxbAe3kJuOgA3kxyjMj8f34jZGMEWpKqb0x3gGXJCO3oMR5fKUlfP5
         Z5/h+6RgleRBlG4TQEwrIVSl+NVpL9fpt3JI7I76byf0HKlyH7UP90hOZmH/iAbGiy/K
         4mAfoNMNua0MiMnYWLRyV+U5m5HquP2pzyPLGsnU5/BHoSQJLZMV6PUXP1siYmKSjU+M
         NVdXfDZ2Sz7c7CnAjxWCLLeV2meTFjRJ7Qli0vQnAkPsc3usD217GLqRORT5Iv3iQsvr
         y8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737557; x=1797342357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
        b=1cbnrL4rdLwixSBf6TPyWxTTY3o+1ARTRhXm6qrELv2ypHBMIj5Q/wczVSpu/TARyA
         gK7lm/w4xPeZPx/0J0QF13PFu2/2kDzwqqNVkU16P5SisGIRNxwrmpf+ZICM88v3lb2G
         axFi0hKo0+2tgbZTnl2soWvfpGLMjgX53m3oVwCIkdim3LmgXhf1NJ2Ru/QmG6pffu8f
         cE55ZwkRcJESZzx2an0fjrdqvUsmGXQBUJ1cpS0WfBZyVyspIFpX3PULupI1DT3W7KD4
         OYgsyEVVpxeWY/OzK2STfGk7qJd+07WnLF3/u+QPDb8Q36eGENIVwn1EsZ93IJ3E9CFX
         sMYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHgXtkoeI/5lOa9HvOpjkuH5YorS7r+frizuIkwZvojfv7sjXJ3oTxSMnvyiWXcCh3cG1eN+aI6EVbH@alsa-project.org
X-Gm-Message-State: APuU4Z/pRbol7XjwgdLGnXzYPYC3lfHMDYcD4Ycz4AaQ34j9x7xRmqs+
	gVa/wHDsS9TZyr8KJU+RaETNvaF1MXcFrOd/A0yOfsa9kGEWwKXm8QNfni+hRQaEzqRQmX2HZ7L
	aE37k/o08rDzZPIoRa8KOQeJ0YcUu6rtMcpx/WggkY0tvPY5FgnsFeCDdBZnb9tJg9Q==
X-Gm-Gg: AZFdTZdQxOkwL9aYaTdO1hGIabH05tkdmb/7NLFDrKbV57dmSz0YWAVHqtDHc+TFWW5
	PgNBTUV0wzooTomI2JqYG9uZGvQc6x2CJh1jYtuz7ehkcJptDKDddTzIMADRzPMX/hTyTbMQYnY
	VK7yVrKSncSLuPvdiiyoLLeABuXKuJUlfOMBgCyfnzt9fe0OLItHDvYEXWM9XnIXbDnpsWMhlJW
	Rw67rdk+lvfSRo6Ek+a/9sdpvl7jZ/y7AJr/DgMJnEjCNBOGZwo33Tl8+ZYC5RtB0sUIKFb0O1Q
	mpMzUv5KK4nw86vsnvduIIUxAN78qhWQ4/1qvq0fxgxcljnWAWZy+Htf/nPpMBE73YnMROTLEzK
	V7B49c89UrIHUYGP7WylzjaEYI3qtiDQYYM6QGX9iNUntD6S2ut4Q651WDkxMMHoN
X-Received: by 2002:a05:620a:404a:b0:94a:42a8:da01 with SMTP id
 af79cd13be357-94a827939b4mr2135201385a.24.1796737556633;
        Tue, 08 Dec 2026 05:45:56 -0800 (PST)
X-Received: by 2002:a05:620a:404a:b0:94a:42a8:da01 with SMTP id
 af79cd13be357-94a827939b4mr2135197285a.24.1796737556094;
        Tue, 08 Dec 2026 05:45:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:55 -0800 (PST)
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
Subject: [PATCH v2 2/2] ASoC: SDCA: class_function: mark PDM data-port
 terminals
Date: Tue,  8 Dec 2026 13:45:43 +0000
Message-ID: <20261208134543.76920-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 9wK_uUx0ecW-8YUGGMLWqN1cT9lhnczB
X-Proofpoint-ORIG-GUID: 9wK_uUx0ecW-8YUGGMLWqN1cT9lhnczB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXxoEWQxN//+wr
 b7QLpRERmT+L8s2P2fX2PIFbN7+2pEEez9wAfyhncU1LoxKwu4+ni9oDQYxqCoUb4jDFIS+G8r+
 QXVmQrigP2mRedpjrJv3y/2DbwUSpyGv6Y4w1sXmTNbg4r4OLfdw3rTSvHr9W39k0N/g0xnqi8h
 kKZwuhLA4c0x409pUAn5icIp6bmNbQna4b/Yc/9B4PfckoUs+VoV1FXmMswu4sP+DediSStsjUE
 Mr8PzhEbyyf6p5yin//8vCBf8AhEOv5kWklDZEt39v0qdsKNW1cdbk+JfrCy9W/QXetDbrP6QZs
 CNKdtH6UTfTIXEE732cxWTtOchb4dJBCqYyUIl5PtO/JKc+tbtgdkhTWybKiuWozwxgCecJDKc7
 25Ppk98/hjYZjcK0NC5FSNk9R2qW+j3YHe/uU0A9Kmm1DvWTkhBMROn1IKFOL93XYQ43ZlXHUf0
 QUk2qjZASH/w5QC2ymw==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b180a15 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=w1d2syhTAAAA:8
 a=EUspDBNiAAAA:8 a=0o_WhHQcJ6e7tPDH-2wA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX78HANLY8Dyqj
 jOuygPJwRM4Vp7sNgqbBpR5GmNC+fhlrRLiRyytxzh00K9eL5sJssEpA0Rj77TRaW/LqHOVbCJ8
 IKg24lGWb6Mx1Tg1KmYCq+n8dCc11Fc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080047
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BSXWPYCXEYS4ZPHBFRR64NRGXMMKYOJ4
X-Message-ID-Hash: BSXWPYCXEYS4ZPHBFRR64NRGXMMKYOJ4
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BSXWPYCXEYS4ZPHBFRR64NRGXMMKYOJ4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

snd_sdw_params_to_config() leaves sconfig.type at SDW_STREAM_PCM,
which is wrong when the DAI is routed to a PDM data-port terminal.

Set sconfig.type to SDW_STREAM_PDM for PDM terminals so the SoundWire
core sees the right type and does not enforce bps match against the
PCM-container-width value stamped by the helper.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/sdca/sdca_class_function.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_class_function.c
index 1f0b5954a948..2483ecca7469 100644
--- a/sound/soc/sdca/sdca_class_function.c
+++ b/sound/soc/sdca/sdca_class_function.c
@@ -143,6 +143,9 @@ static int class_function_sdw_add_peripheral(struct snd_pcm_substream *substream
 
 	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
 
+	if (sdca_asoc_dai_is_pdm(drv->function, dai))
+		sconfig.type = SDW_STREAM_PDM;
+
 	/*
 	 * FIXME: As also noted in sdca_asoc_get_port(), currently only
 	 * a single unshared port is supported for each DAI.
-- 
2.53.0

