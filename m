Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFF9606A32A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CO5t2IUU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oNg+tD27;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MDgRsBm6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F0E0D60726;
	Wed,  2 Dec 2026 12:00:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F0E0D60726
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209258;
	bh=1bxOvh8mgLWSVXoWfajGz+FrbFPBRTw8ZsHYmdXtHIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CO5t2IUUTDpFTqNaSyymZDL1vpor3loSdzRndMlNGOxmtipej6iyNA5TyD2ll6l5P
	 Zt1hY2oZv2L7Uz2xTWc43ygB57WEhXwON3xlr/+NmacSbVNlVd1QYu11pNHF2MudR4
	 Ut4jV5EbpoQsQWzL14R1NkNDiZXQzj5wLlraJWUA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 44418F89803; Wed,  2 Dec 2026 11:41:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 686EEF89E49;
	Wed,  2 Dec 2026 11:41:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D416AF805F6; Tue,  1 Dec 2026 13:48:53 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129318;
	b=Hh3vTlT3mxVk1jY0H2lSJ48m678igjduYJ2/aPH15z1adj3090gVn8z/irQ3H1+OvCMs
	 ofbEBG58qeBomNks56JRfNEx7nPiqKSy33BmlBumtN1bZSz13DvF/DCgJMxm1zxF21lGK
	 yXKvj4WHxRt66tnUAOZ4MevAUjMxrSLWCiXl++Dl8XoREVzuqBqCFLC9jETnqC3QYYfBQ
	 HhLMDyrIopDIYbF3LDLwwke0WkYxbZ+L7jiaBm8v4VzEUmNEdkl4tb/CZq9OeqkLAckTG
	 Or+4qNM/dHLWoAVVmNNesQkmPWV/9xkcIOO5NJxvy2NLh2USq9cUbPRTbCMjBHtcUvg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129318;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=1bxOvh8mgLWSVXoWfajGz+FrbFPBRTw8ZsHYmdXtHIo=;
	b=be+TmYBm6uNP+6mu+YKPcohoxq2jg9ZpCJbCVtC/BGqJ0wxox/4hgiIoJ2mByH2NFm3D
	 FUlR/I8/cDsWhff6TA1pY0SxylgAkDDT4yI6KHxeXL6T2tTFwtm65RZPUKeLjxqkoJ+jG
	 BGpYqpLsRWUvy7tUt4EaEK/yFc9lRuCFgBUkFzLakCxk0a+jphkKezqp6im7YHoEGX/Ad
	 fLDsbg/DIWCQ0aanjP9/tM+pazOB70/mu28L7lamevYzLjd5mlLdBR1V1JXP/LUgqu9uL
	 9x3z17b43q2m8Pz9f47I5tJ3M9i8Vp1uPfknzoqlXXQV1FNNNj+Y+DHJTXn+tBcRxfg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=oNg+tD27;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MDgRsBm6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D4EFDF805C8
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D4EFDF805C8
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=oNg+tD27;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MDgRsBm6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ7kp3856882
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2/sjUyl3AjO
	qVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=; b=oNg+tD27bWc1oV5swErBYoiZPyf
	GaxfLmQ8xXDUAEgBtFrpAho49sMD6VON/VyDK2BmlXmHYTC1sACQbiCLBOIVxHuk
	CZGnnyAITKtRk6yZjQ4oNnmlhIe/uEci2ROdZH/XJEusNfHiQDnyka5y/6O6l5X7
	1kJJyj2kmUWVQYPCnx4a6BGmqNFp56uI+na5caq/3vlXsmb8oU/tSHa6+cV/c20/
	b162Y8PkyWCKvl1qommWY0iP61XSoPKgvKZ2WkhOMKcNcAoNMY7wl/UsPLu0kw+7
	IP10iSxi9p1o5VcXy2+8Ym3s/MYYAzLq54RPhT8jxk9j+ecIGZi69dPvXjQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14ms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94960bd17b5so1783300585a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129313; x=1796734113;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/sjUyl3AjOqVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=;
        b=MDgRsBm6ZMuvGDYcl3oZu+Yd5KMGPVJYzKtWreQhgOZgCVcfJVn/W8/qvbpwfIB6kt
         MnE1WtMxDysRHzKXDAhr26wdpkAfb0CZ241nqsbaHxb33zQf7S3Ku9Z5A6MndOZr7/X1
         N3XWb7gmaHJg9fKpjTj4Qt0HpJ7ZcWH0/cjZ05V4m+v59qgSHSF+guSxIw0Eha3mc8O9
         sxMntZc7nHE4FrTxrQKdETwtPrWsFyjr+qXkERSgF21DtCvfQBqkfFY3VXg56Ergkxwf
         VpBgpDVRmQ0x6cwsJIs4B9XMJeipK9hac/iqfY+gZkZ3QK6F89AwrnKCbhQcq4H0b1MW
         LAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129313; x=1796734113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/sjUyl3AjOqVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=;
        b=1ye+gVh3Do3AjpFEAJ3COSaD3dPBEXhRfFwXACHm6JOmExrEuThKWkTCiCGBPcf4uD
         Fe1eTobXavvqpigdZ4uDqgrzw/7/i3y6bskCAlurpqdfPegiS6UrN0pjoFxvjNIWCDoU
         FQKa6gC4p5e+c1xpO51SnAFhD+ZLWxVWYbr92tGBAP1hM3nUJv35Pix7Xd0NjCEmblxx
         0Z/fYOoI9c0nWufqi7fsEZmy5qQka9OD7aGjjt7lBPX2yZ/Utt/bGhWFxH86EDp8yrZe
         xKUBv2V35fnv/uPBD3V+HFf8HGrWp6PZfLS9ahSpc4JYFT+8Z41yYoPpoWFV/qW+eAAZ
         P67w==
X-Forwarded-Encrypted: i=1;
 AL+hErEACy+rBm29JnTmpvcDFU+Fxgqfx7wvwtfUlIFRZeSYKiV2kYJc6MjbFpF0kPYnC/q+eLu3E2w1mkUL@alsa-project.org
X-Gm-Message-State: APuU4Z+zM7A5KeDrfo6lutWIiXvkE0/JT/EO+lgUHZ0bbt8QXGuDOQvW
	pi3kmTFN2MClutIicER8cRV0x6Lmje9YmPHx/NqMGUQZonkPhP0ZCyq6rUb+c160RbFgWZK/gwh
	qfWg48fxUSkJDqhCfjqDJQsyoijToWFSL2sZHbsLWLZcVV5wOy5PczXrNGTQwFADebw==
X-Gm-Gg: AZFdTZe/Gbf3ZgDtKVxc+25sQtWU5bEHtNbyq3v5CmO0b+yBL/4Ig6Z74x/Fk6x6EN2
	L0YmdjQxxLdsxy53tJThs6uxjhJEf82xyApg2KcacqUUC51Re4/dBJy9srPMRp5dmiX/E7GOky0
	NPS/m2juRKcAu2D35GAQdQa92Jf/d/9JFQ+4FIlSqQAm4gWGMOcVoZyVnkVCs166yzGucUifJYr
	t7i0wMApVa8q4A0qCikEf/KkDLn6d0RZDWcD23Mnn0Iia4lBJIvYjbIMn9Sgno1sms4thtvI2bN
	/RQWLmY0K699XD6QviG8godkG/YPpOiqCC2MjBtjliWpfs8bP5Ea5eab56rmP7rrjVHChtdEwDZ
	TWg06tEakP7utLi/4Bkp+FBEoKeGc57K20Gcbh5FJyWpLJfOXDVjBi8Lez7z3r1F0
X-Received: by 2002:a05:620a:6493:b0:940:e34a:aead with SMTP id
 af79cd13be357-949ba80fa2fmr6222582485a.5.1796129313434;
        Tue, 01 Dec 2026 04:48:33 -0800 (PST)
X-Received: by 2002:a05:620a:6493:b0:940:e34a:aead with SMTP id
 af79cd13be357-949ba80fa2fmr6222576885a.5.1796129312843;
        Tue, 01 Dec 2026 04:48:32 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:32 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v4 18/24] ASoC: qcom: audioreach: add live speaker temperature
 (T0) readback
Date: Tue,  1 Dec 2026 12:47:47 +0000
Message-ID: <20261201124753.196748-19-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ikL7IuvYcVuFk04PkpiSd-ZHHiXM_FOy
X-Proofpoint-GUID: ikL7IuvYcVuFk04PkpiSd-ZHHiXM_FOy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXz+MtAlQZcapV
 UrEnmz4MYs+Rri7Pp953l4VdaIu2fOv4S0jkaArUOTcUvXQx1hBLBXAlebQe2LiTIBHbfXTcW11
 OEkjlokUfq/E1cHM1508eKbuyIJpKfFgIoxISRbzikOtb+iZAX/h0pWMz7Xq+jqOW4BK82ThR47
 lVEuF1FaCmsQ4n+gG/cm5oBTjr46N7BrvNt8UUXII/hEDtscHlh2sWfKV5YqyQGZVzjqsIyps2M
 Vw7b5LkFk3n2rhfsgq868X+MQSr+B2tzEJ3snYbOv9ds/xLq1wAL84rDDHvT9d5/UaHMDGSdnFO
 zoS7ZRnAIiTecSc1OEjx+C69mQ/tNIOyInCh8r3q6FT13QHUSAu4d1wHxKNI8T5g2wLo6+eiulf
 wyV4IMMzw6Tyvr9Z0jlNm736SV7BIIWxEC1LulwpFpT2J3hsCp1QcnGJ1pUbZJguwZk9mbVeKPi
 QFfflU0fV/lMwwDm5AQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2M4e0gkgeh04
 WGKeCBrd5dkAjzyuBmNJ2uSBhAdDcDc3hSAbClvK3U4CfEcbh+ReKNQn/yNhQrRQlmSgPcBJAT2
 s4SmClqyj50sdOAdlIenx4c2Wva7+50=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec222 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=jt9GbcDmORiCJNAdx5sA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: VPTVAAHRSOKOJFAKOT7NFG5FZZQOAWJB
X-Message-ID-Hash: VPTVAAHRSOKOJFAKOT7NFG5FZZQOAWJB
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VPTVAAHRSOKOJFAKOT7NFG5FZZQOAWJB/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

A calibration needs each speaker's die temperature when R0 is measured,
so that the R0/T0 pair given back to the DSP is consistent.

Let the machine driver register the speakers' thermal zones in VI
channel order with audioreach_sp_register_speaker_map(), and expose
their temperatures in Q6 format as a read-only "Speaker Protection T0"
control. Record T0 with R0 when a calibration completes. A slot that
cannot be read reports 0.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611231947.lq10qE2P-lkp@intel.com/
---
 sound/soc/qcom/qdsp6/audioreach.c | 66 ++++++++++++++++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h |  5 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c  |  7 ++++
 sound/soc/qcom/qdsp6/topology.c   | 41 +++++++++++++++++++
 4 files changed, 117 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 42e542f30591..3974191f9c53 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,9 +2,11 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/thermal.h>
 #include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
@@ -44,6 +46,13 @@ struct sp_vi_r0t0_cfg {
 static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
 static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
 
+/* Speakers' thermal zones in VI channel order, set by the machine driver */
+static struct {
+	struct thermal_zone_device	*tz[MAX_SP_VI_SPEAKERS];
+	unsigned int			 num;
+} sp_speaker_map;
+static DEFINE_MUTEX(sp_speaker_map_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1579,6 +1588,50 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
 	}
 }
 
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num)
+{
+	unsigned int i;
+
+	if (num > MAX_SP_VI_SPEAKERS)
+		return -EINVAL;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	for (i = 0; i < num; i++)
+		sp_speaker_map.tz[i] = tzs[i];
+	for (; i < MAX_SP_VI_SPEAKERS; i++)
+		sp_speaker_map.tz[i] = NULL;
+	sp_speaker_map.num = num;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
+
+/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read */
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
+{
+	unsigned int i, n;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	n = min(count, sp_speaker_map.num);
+	for (i = 0; i < n; i++) {
+		int mdeg;
+
+		if (sp_speaker_map.tz[i] &&
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
+			vals[i] = div_s64((s64)mdeg * 64, 1000);
+		else
+			vals[i] = 0;
+	}
+	for (; i < count; i++)
+		vals[i] = 0;
+
+	return n;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1644,6 +1697,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	unsigned int i;
@@ -1704,12 +1758,20 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
-	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	/*
+	 * Only a run where every speaker succeeded gives a usable R0/T0 set.
+	 * The DSP reports only R0, so pair it with the speakers' last T0
+	 * reading; a zone that cannot be read gives T0 = 0.
+	 */
 	if (success) {
+		audioreach_get_sp_vi_t0(t0_live, num_ch);
+
 		guard(mutex)(&sp_vi_r0t0_cfg_lock);
 		sp_vi_r0t0_cfg.num_ch = num_ch;
-		for (i = 0; i < num_ch; i++)
+		for (i = 0; i < num_ch; i++) {
 			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
+		}
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 1a79d51e4ea0..2136075d0e87 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -9,6 +9,7 @@
 #include "q6dsp-common.h"
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1136,6 +1137,10 @@ u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
 void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num);
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index f7ac0b455b2d..c9edcc8c72ad 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -20,6 +20,7 @@
 #include <sound/soc-dapm.h>
 #include <asm/div64.h>
 #include <asm/dma.h>
+#include "audioreach.h"
 #include "q6apm.h"
 #include "q6dsp-common.h"
 
@@ -1328,8 +1329,14 @@ static const struct snd_compress_ops q6apm_dai_compress_ops = {
 	.copy		= q6apm_compr_copy,
 };
 
+static int q6apm_dai_component_probe(struct snd_soc_component *component)
+{
+	return audioreach_add_sp_telemetry_controls(component);
+}
+
 static const struct snd_soc_component_driver q6apm_fe_dai_component = {
 	.name		= DRV_NAME,
+	.probe		= q6apm_dai_component_probe,
 	.open		= q6apm_dai_open,
 	.close		= q6apm_dai_close,
 	.prepare	= q6apm_dai_prepare,
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index f9a3e9cf4119..a8fdd73cdecd 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1527,6 +1527,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+/* Live T0 per speaker in Q6 (degC * 64), 0 if it cannot be read */
+static int audioreach_info_sp_t0(struct snd_kcontrol *kcontrol,
+				 struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_t0(ucontrol->value.integer.value,
+				MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection T0",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_t0,
+	},
+};
+
+/* Kept apart from the topology SP controls, so FEs have them without it */
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component)
+{
+	return snd_soc_add_component_controls(component,
+					      audioreach_sp_telemetry_controls,
+					      ARRAY_SIZE(audioreach_sp_telemetry_controls));
+}
+EXPORT_SYMBOL_GPL(audioreach_add_sp_telemetry_controls);
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
-- 
2.53.0

