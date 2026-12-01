Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7337606A327
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=f9Lo/+3O;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHc6unEp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KKWWLfKl
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7AF31606B1;
	Wed,  2 Dec 2026 12:00:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7AF31606B1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209221;
	bh=xsWSA4aFKatu3N0DQhDQQjJc3p06fFMzs5HKLSKvbiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=f9Lo/+3OP2r6lDe8vR2NJ4CrW4tJtcm4JefworfNBNRVhpveIkNT7YCvNFLAfSPdf
	 4l1fAaMqt/Q65jQH2zPSQz3g7ESdxEbHBoSHlv80vYrt7ZElQ4bKSlfpJABN3Ggmes
	 1ZvrzgdDHWeLjNaRWNOkSix6ph2LEvZvAugz3hlU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 06738F89E01; Wed,  2 Dec 2026 11:40:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7F64DF89E0C;
	Wed,  2 Dec 2026 11:40:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D42F1F805EE; Tue,  1 Dec 2026 13:48:48 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129313;
	b=D0R3lyP6nLq19udxO5Nf+BQXrqR7qwZ5IrvUF4d0S5i2RRZTtwOGxsKwM63MaapXlbWr
	 WMREfbl5RNovuY5I/gIRDuWqLeLpJKqOj8/CDoVjexRWnMgmTCKKYdzGQX+BZuTZ3Mecj
	 nmYEs18nG+BU4a1wQrFTnSRa0n5kt8TBoXgieBN+5W4WjiXDTqbSwJ0e3mTGh1ejBGwVJ
	 FcpTsnAm0O2Hy2EtzFqXWzltc9cQ1dmhDele6Bd1hlsa+WHj1ex8cz3GUKlv+wLoUhqJf
	 7y0TnsowrJZSIZv0lWe9TodfOW7R4lq3Yhp8f9BaI5BEFMiqxBbbPzYilRHT6kMlBFA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129313;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=xsWSA4aFKatu3N0DQhDQQjJc3p06fFMzs5HKLSKvbiw=;
	b=OKbrEIfjdcSKA1/yx7hqFLma9EpzWBQ68JZZ+eweAPvAsqOs/eKbJemPhoqyX+Zy3Utv
	 Hc3jEinnerdgCBccdMqEYCGKTyCiLl6bTEc9lKF5+85M68iQ0EbAD4LaUdrSKAwOiKTVf
	 eNJQUulntOCU2K649bO/Ceub1fNlki/+6U5EMX9RtBncF4e1LhpZZqY/tl9pF+7aFIEgh
	 YN1Qv1QaHrtooM4gtsxRcEW+Zk+NtehXy+uNEmXl++luruBFneWJ1+75z/RUwW7PAxqI+
	 91rWS7TEBehgF+YCszUUISdVX+L/WGH5Yt2kNe7XznhG2cKyoQCt/hYKltMQtatfOPg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mHc6unEp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KKWWLfKl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 115F4F80537
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 115F4F80537
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mHc6unEp;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KKWWLfKl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQB313856995
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1BTDfKiKNdl
	LSL1COSjrQ3wRrY1DC7fptsdAO/Dq+sY=; b=mHc6unEpcZDBP3Nl6B75NQUNwUJ
	xZGY9pYZqs+6P8KgX+wS31Tyyi3b8jDkBo9A2nih92b0NLtMeRAC8ZOfMrnVnoPB
	69Cc+ndUlTOMC8Nrjug4FPNNWFoBCiq5pe41s35PMZn75+MpXtb9ogdSAAls9m11
	iOhIoL/3tqv4jYxDcqgzcJNq1S0a1vQTz+My+FWs6pTP0nF2E1rp1FK9gRBvgIIx
	Z0bUNdftsFbJRDncnFoHayvzyvAeKWuLHA7f5ALbpcOtkppCdk+ZDhS6QMlZybQk
	dPRFqL+lVATB3OIyz6JoO0S2+tZY1QQ2CmbzbFINTy/isDyQq5rpB0B59Vg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94a1db3cd3cso629180485a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129309; x=1796734109;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BTDfKiKNdlLSL1COSjrQ3wRrY1DC7fptsdAO/Dq+sY=;
        b=KKWWLfKlxVr/NE7NavEuOpfm0F9jt27XBMQGA6asjX3T+g5W7/2Ygq2Ix6RbYY20EI
         rqwu6vpXbSONXW5qNbFF/uF4QJ42Bf5K3f19DXu7yK6GIag5BpWjGdDGvJO1AXGROydP
         UURopjIQvei6nFTEBC0tBcV9PGI6ct4CcLgV7blD+dlmA3qGP7feqnmC/TX/uWbuG4ph
         mkgoTItiwo76qCQS2Oa+wOnu4jaoGdZPkpa1Fw/2mZaG4jLBi9EiJlBRshkBML23yI7J
         gDU/paHNtvHPlWTziXnvnm7qhTWk3qR2P5X4YQqcLeOun66XwVcoozPZ4Qf15Jy1zjfo
         JuQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129309; x=1796734109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BTDfKiKNdlLSL1COSjrQ3wRrY1DC7fptsdAO/Dq+sY=;
        b=25V6ludDFUQQ8/jmvnLGRkzw+dxJvfPncced9TeKc/nLplSKe2iWe1e9I73PbfCvcQ
         /uKrq955YLYTFV0xkPJ/ioVnKecZ7ZtqgHKUsTTOQIHKaztI1O/GLkY0aDuNA6gaDHA2
         b9188enLO1PR1rPZNXxa/uNxWV539LsOSV1+yqGnfuA3qZsl7r4Q4me5yGPRNQI/tiCF
         sHi7eSkXqecjJOLKDFaMIpkBqVCygNCKy4n/w4NHZ5tP9uAwh9tXeP4gewt/QDuwX1Do
         cQLlMx2mc6V9sghxTeR92wECGfko+fhf86hHV2W9FCJjZaThMgvGJ3qxvkhC3Y/U/lKY
         stig==
X-Forwarded-Encrypted: i=1;
 AL+hErF7rrst/JgjeMZnCjXuzlG9MY5ckHeiRXdkvx3R8l0VeAodcUUMaEyDAC5w+r5c0U0QMTN+hJHKV2nx@alsa-project.org
X-Gm-Message-State: APuU4Z+5VBW4CtZjcY39dOocw8h4PZLWffZ+gToe6BcfaIdaAMPRCl2o
	9+9CH3KZ2yrDxDzahBRvDcMunip4BZ8v3gseGyS1XZj1kXnzHB2FsnEiI+/5zHbQVgqZ3KcSC5H
	DM+T3gwM3Vm7eQaautZ6ptKEBA8ldqRQrXfO92d2yphogfQaRh/EbRWtA7cfKxSM+As2iokYlDA
	==
X-Gm-Gg: AZFdTZdY+U+eFcJ7nNLbmn6toEGCA8bySJeJMUN4b2lFFS+HYWS/Zo/Ted6RxV73Yd5
	Xm2QwVlPJ2h5g/DSPt39C2UYL+n010OZC8CTiCWq6V2vZ7oX41T3s4SABR2/KpMuoGYc19AjLzU
	wrcsFriGLQdanEnctO3PJt6Sh8SYaT+bC61kg4b2TqFduyZC7FLuuyp0O3dmu4R5runW5u0Qxvb
	fRIvlqvEmif4M4DENqaj3cYE/UtEMO1uSuz3CSq1EwzuxYeoguborq8rFJadg22vuYdm5i/6Q1m
	2o3zoed1Gjw+k99hK77vNgR5S9BcA56PXPMWJw2lJhkbcpGZtev3ICJOKTcGoWVicGFtNTUOTxu
	geL6wP5rZIpgmLjw4CaORvjjWuWhcALXX7971JhOcqHRY7wqVZZNwIZvnHrJfvkfw
X-Received: by 2002:a05:620a:2988:b0:93f:57a3:71ab with SMTP id
 af79cd13be357-949ba9962f2mr6711799685a.32.1796129308789;
        Tue, 01 Dec 2026 04:48:28 -0800 (PST)
X-Received: by 2002:a05:620a:2988:b0:93f:57a3:71ab with SMTP id
 af79cd13be357-949ba9962f2mr6711796885a.32.1796129308338;
        Tue, 01 Dec 2026 04:48:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:27 -0800 (PST)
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
Subject: [PATCH v4 15/24] ASoC: qcom: audioreach: send static cfg blobs to
 speaker protection modules
Date: Tue,  1 Dec 2026 12:47:44 +0000
Message-ID: <20261201124753.196748-16-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 5hvTe-sk71hiMVVZzGWGXJ1z2uCaxy79
X-Proofpoint-GUID: 5hvTe-sk71hiMVVZzGWGXJ1z2uCaxy79
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+OnygMAyvHor
 G8jAGIdoWTiJGw82tiAaK2JflMbu2DtbTVNVr3cPc9t7hyFJLaSxXdJv/B7o422fup1CUmorCiq
 n6Eh2i2z3a+BxR7kIB1PO3MuEgwocDqno7o+SL3q/lfrbKMgjP3t9UaxKvEpwrBTh5n6EYxKUnv
 UvB6c9m4U7exXivfAOFWtuc+k0ZGFD3ZyiKml5/WNdlLj1A9uISkgqATeDjlq6lwA4HGwBm6pFZ
 4HF5HSd0MxyoZdqjEUt+uTofArmgjv/m9jBBHO2PwylINr2cLk1PCCoP/SIsbvbr082yQcZR5Hw
 rfOrsMyvQtdKULW9zP2mHRoSpEBQmYNhNSNVI7oB/uySHmxRX3GH0uRctIw3cZ25QxNskNnTUoB
 fPn9AJw1ahoQCXLpgLD9dBGbBRYyH/VuXqbK549uIHsZEi5Gss7DmbUNs+v3NNidrLmWL6ipJ6F
 gJYddFthNrNjugN+zWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5EpFu2Co2k0o
 KWLxbeyv1CEvF+JX/adMaTcgHJbhgrK3vbQgyurtANKoSMm0pZKXjgZ5XZFc5MH4VgntJ4bvWRE
 V366OyXSbikAm+A4NaUS+SJmn/khUTc=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec21d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=OAJap1ZGhMVArrtS6vMA:9 a=PEH46H7Ffwr30OY-TuGO:22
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
Message-ID-Hash: NY53CEWQIQSOQ4T2RBHT3VA7UVMOPOV4
X-Message-ID-Hash: NY53CEWQIQSOQ4T2RBHT3VA7UVMOPOV4
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NY53CEWQIQSOQ4T2RBHT3VA7UVMOPOV4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 139 ++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 19e00563c783..2c1ff8e65b67 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1923,6 +1923,141 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word, size, 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -1976,12 +2111,16 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		if (!rc)
+			rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
-- 
2.53.0

