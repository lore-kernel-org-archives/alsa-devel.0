Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F0C606A327
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vLs3LFrp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdrVOVdl
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DAF4E60304;
	Wed, 16 Dec 2026 18:09:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DAF4E60304
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440991;
	bh=ot+wS3/MoeIU0pHfab04WNWo0LJ5c/ao2vkDGxhO2iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=vLs3LFrpwb80jT1uQK3SFm4PObB0eIEsrQZIJdd+o/JWOi5DlnbaS70QUm9pmEZ8r
	 t5jD0WBe7sgWDTrQUIGuZM2msOdnJQD7Wmmd47NZlZXOtvAyy0jkEH8SEuZygW0BHT
	 wyanAn6SqRP6MB9aFpkybJJjOL6jLOQfreIr92DQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 64A35F89867; Wed, 16 Dec 2026 18:03:56 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 949A1F89874;
	Wed, 16 Dec 2026 18:03:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 93F06F806BC; Wed, 16 Dec 2026 09:04:11 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408249;
	b=dqj9OZJGT+A37WE3SMdSughvhThI8l1ocKIYA5iq6Ggi8/gmcBP/Z41HHYPsc+ZZ1vnH
	 AjrguoURcddwwR11JJ7u9GxS4bDuW6H+rMbGmBEIN/RLlh7xcFbe0Y8QQEaDNX2SHHDg4
	 Gtmvtb0fdiPdmo1AXZuZcriYMT1aYkais52I8SwZZQAh9XfUkjKy08nX8y6ouzg0iCZHC
	 Uve3U6FT/8KRxfvC0A5sHjk2ZVDO0juxMo83BID1hJK0PID13TsCxiBE/fikzYrRw0u/e
	 b/F0dkL8DN9iaYbWBv11e4W9ajNx9bnGa3vv7AGc6zf1o8QxvxzH+ubr5ix4C4HVWiQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408249;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=ot+wS3/MoeIU0pHfab04WNWo0LJ5c/ao2vkDGxhO2iM=;
	b=O48Rp/oIrbUR0gPvD5Gl0mJzUATTNEX+haeZe6/JmsTGo6dXhcxN345EZJToL0ajzz3D
	 +DFYYsgbtgxS+ianUmx91gCThOGOLwsQmtoOk2A/Roa6xaxciHbBY1hR9Fsq4ovqQohu/
	 vJGMja/u97PUKvvyzPAMKTNlZ14DCwGQ8obU+HbQxtdJA0rQC/mQMbMqh/ziphbF1Dqvt
	 ed7dWgrJu/Bad+h4aqwqWh627eqMdxc7joeVe2ukjoriVWLCgmOtTPiu8d19t6tLUcm1i
	 R+OTJTd0kAR3a6+hG33jWIAogapOWo7weU5GiMURBiYZzI7QbBjrhn50QY1v79gO1Cw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SdrVOVdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 736BAF8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 736BAF8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SdrVOVdl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7iU341744336
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6fDpFQWLZyb
	Yvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=; b=DGed2UBHkZt/OOoJLS+vyJrvHO8
	p8IrmtnG9bhbc/xkaUpcXkQz/1EvWQPSHW+O4OMQ+WV76pEzTpvI/RKSQeyIFho5
	L0hMu5AI8VcjPFzf3MUhdJUC6pvM7lOYkr7LJzJPSFKDZXoBMeCDFAtCkLFfvlOz
	WtXm3HKXHdGiT78LHM6pZVNV9z0mZ2iSfEXDuTYRcmJjyouUzE/Vm6nYSQL1jvAm
	XPZS1imUGAtkhk+txBPJpLrXLB/5/jWd3WGvmYskUiUjWu3729OX+wPRcnWMY1kz
	3YXwKY1VMbZ3xwsrcAWEmtoE6ISdmpqj+FhmA8ArL2gJQAHJHlaskwebrgw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftndv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:06 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db14716c4eso1098985137.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408246; x=1798013046;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=SdrVOVdlOGrjF5BhnkRxnv7YqRzYEwPBBFxN32QBN1xnKAB/JQ4WqUl19JJLHb2BS5
         gklPF5z6Eh1MiT3Q2osSNa4p2zeNwNCVy9IGw1YyzRkJPjehisM7nAGikeEkluj3ZYrx
         X+d9arbsy2FeTReDHXlYrsFCGaAr/6JwkxZxHexxPCW4IHqXeQrFKu09ZIVWGJHRCjiR
         eg9+yvWOMSQpTw/pJ0f+Owp98ZPTIAHu6oCrTgaGPxlwqoG7owQhJMYFXQJUk0CG/1HB
         +WDbkC5Lb+IXLRVgisyHiQ2gYVhOC+eAq4TfDarVIS6WJSAy62csVvefQS4ISqiisdS3
         wPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408246; x=1798013046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=Nnra85yOU4P0iz7n3jCQkV/KCDmQPF5EPC60FHYygYvKRUF5lKQ5IvRecJ2sxk/rKX
         PcUXkzXnwfOYaKMNsu+zqn9uASNW/4ZOzKs2KYgmEYlL3MA64mxRNKfLRYZW3OLAqjhQ
         Kw3pHEIg3hcO0VVls5X4kdQnEl27qfBY09Ncd8oHMyqPmB6QsaCM5VXWq8n8H2yBPxX7
         sL5+6eT5vMGKMu0slc/2kL93ht6oWGwb1TIWAz3jNATf8gwI/YA8hG4TJouoUhOBn8jw
         DllMXjPX1RtbJ3V4YQFXis6CC0DNAK9snmRyrkHzhi960GJ+7ov1Ra+POmPDRSUBtMEJ
         ggSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFLPO732hjLZtVgx+lKyKssvMsobKP1OoetnSKDszu0StIgbB/UOnDRlA89IbSk73+FXgWCpV9kJq76@alsa-project.org
X-Gm-Message-State: AB4q+uEW/c+Rdwogxb6EjzgkCOHLevw54bSCG70MpEdLZcDFsd5D+ETW
	ltg8myXAEOzxTV1MTpCOVv5TAVHX4CvyHxODl3/oDlvioJadFidLY5e4BJyaFCEDr7q9IxDcuqZ
	exw076YjoVjWy6WZ8ViCo8gFgxfoW9uJMXgaxjmXt7M6K1ipX75meRC3TwhmbvMkTPu6qTVfoig
	==
X-Gm-Gg: AZFdTZe5uVEouJTn5WpWKRlNEXhekDUtb9l2lE63vCKRIvgt8Ehx+H6Pfb70amh299W
	rM6+gRFTMqK0VngmwjsbBx7gRnv4EAbHYVuaDL5pmTpNuwL/XKoEgy+B1BTFk+19i8z0+lHgIaS
	W5pN/+CutOxwoMgQUwX6uA5O3kuwX4HQSAC9pPdG6LwE0dq2mNXBCUjmWsJUrI5Dfs2/AVm4aUe
	m03jcS2mxCrVeXoW6OMJX2mt9FnBSpSIzPuBecPadN0W6GLI4F2sytm79AGKi+/oaTx2qUczuqv
	+fJO4bZ0r72UV6sEqjBPecy96vO7975Nd/iswWHS5yeH9JT7wfCmslkIitC/1goMY74/xKL5sef
	t6fu1/ShdsU5euh+N79x22JzMinwB97SSCQKf56Qq/H9WrLhyDVgDJQ/5HVj/zpRHxTYd+wYMZ0
	Q=
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id
 ada2fe7eead31-7dbd2486cc8mr322891137.33.1797408246069;
        Wed, 16 Dec 2026 00:04:06 -0800 (PST)
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id
 ada2fe7eead31-7dbd2486cc8mr322872137.33.1797408245555;
        Wed, 16 Dec 2026 00:04:05 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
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
Subject: [PATCH v6 15/25] ASoC: qcom: audioreach: send cached R0/T0 to the VI
 module in normal mode
Date: Wed, 16 Dec 2026 08:03:13 +0000
Message-ID: <20261216080323.19893-16-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245f6 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=DQPIJUV9FfOCZasrw2UA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: r8FYE2VdIyd5C6Drk6PxC0hKDqE2QsQc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxlUVr5iwDSPB
 2C0s5/uX4YgGCbeFmXlvOmn7skWSIliyXNExrsrdt7yEgVONkHg2vZ8dwgxk4/6HED1cAluHQCw
 m9N3rVdpaMp/V6PxuToQdlBZjm5R1NOdS4Cm/+Up8ruqRmXWpIztZsWkhLUZyKNrvHqLAQ5qRt9
 C9yqusjE48NgVlL7V12129f9/k2jId/QPuHPH3R42k6SFtKtyRA6M4gARpzLN0VGVhDGhifXIaM
 9YARelFBgTMjYFDdRKlcdtW6KEagARkSh4QSJqIBEQ0nwGNzzpaD7g7tLRp3YW3Z+SEALIRRQjo
 t4bTTtn/0f7imAlwcvvhxdcMSX2+LQBai4VQz1hrKR4eCnGb4KZBAfwqWVwBgrCajq4pRbJx4cM
 2AK/dn3wL8hQN0vfz5vLXkTg8Nqhu/hvbthmr3CebVgHKgn3vnUz5mIqHcvRqiwGk4lc0/WfKJY
 wyWvAhfTqfKfmA/FVaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8jMRyhyZeDVs
 935sdVWSgrP3GgTCPhyj83yRW0hURX2gnIR9ZWQGM79ly04up4pFHrLBSrAIPTw0y7E12keXOqt
 k9O7v1bIstO3a2MfOhxP5Cr1MOWaAWc=
X-Proofpoint-ORIG-GUID: r8FYE2VdIyd5C6Drk6PxC0hKDqE2QsQc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UZJ6DBRYPZZPQVS5MYD7XNVMXPDSNK3G
X-Message-ID-Hash: UZJ6DBRYPZZPQVS5MYD7XNVMXPDSNK3G
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:32 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UZJ6DBRYPZZPQVS5MYD7XNVMXPDSNK3G/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 176 ++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  21 ++++
 2 files changed, 197 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 42efa9a229e9..bce31501cb4b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -37,6 +37,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -287,6 +296,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1607,6 +1625,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1675,6 +1773,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 		}
 
+		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+		if (success) {
+			guard(mutex)(&sp_vi_r0t0_cfg_lock);
+			sp_vi_r0t0_cfg.num_ch = num_ch;
+			for (i = 0; i < num_ch; i++)
+				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+		}
+
 		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 		finish = true;
 	}
@@ -1835,6 +1941,76 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	if (rc)
 		goto unwind_cal;
 
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snapshot;
+		int r0t0_sz;
+
+		/*
+		 * Snapshot under the lock so the SET_CFG build + q6apm_send_cmd_sync()
+		 * below run without it held. The response arrives on the single-
+		 * threaded qcom_apr_rx workqueue, and the VI event handler running
+		 * on that same wq takes sp_vi_r0t0_cfg_lock -- holding it across
+		 * the send would deadlock.
+		 */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snapshot = sp_vi_r0t0_cfg;
+
+		if (!snapshot.num_ch)
+			return 0;
+
+		if (snapshot.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snapshot.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snapshot.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snapshot.num_ch;
+		for (i = 0; i < snapshot.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snapshot.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snapshot.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snapshot.num_ch);
+		for (i = 0; i < snapshot.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snapshot.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snapshot.t0_cali_q6[i] / 64,
+				 abs((snapshot.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 
 unwind_cal:
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9774c6edd421..3204244e8eb3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1117,6 +1136,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

