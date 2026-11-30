Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F572606A33C
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=g6Hyl6M1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9jeGLfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0LPbzTj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15E0260304;
	Wed,  2 Dec 2026 11:45:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15E0260304
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208325;
	bh=UV7miRm0cQ7Ca5lmuvZwM+B6Qm3HUwsuVmQZfzCwWlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=g6Hyl6M1XzD5sAjZ5qaw9jDMA+21OV5CPYNa5hCw5wzkyyRQdido5ufzsxBoCtmgR
	 J1sRFo2e1Ri7myXLyF5OvX1ZdzB+LtzM+bW/x3MRlemeycaj/NRNiy5Af+/+Zfyvvm
	 xaBUiFDgTYwQtSHonLSSIkS/WPjLkPg5E+ra6a5A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 118C1F8993E; Wed,  2 Dec 2026 11:36:09 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9683AF80C90;
	Wed,  2 Dec 2026 11:36:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5FD0FF80525; Mon, 30 Nov 2026 22:23:26 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073804;
	b=OGTlFFmJIdNXBuqYJp1wHkNdsa9F2I25e+mrL9Rg5o5KhuP7JRl4+aPmRNp/yhWd8tvc
	 Atdi6OEjkqOIuwOVcj6bCju+2udUTVfpge8F6m0Mi/1YWQyvYL0FOJUJSLLlN35xti99Q
	 o0h6KNDaOTXibM0AhMLiOE0lh0BrFasXTn6Lnh7hPzp0bvTDOnlFmLbJTnLXzY9KFfBQW
	 6KwxyNuJepDcYNIH9pKvPyDgAFL/ksjhNwdKU5cKRJnwnGK2bdFBw29eEtBW6yEeBYkck
	 774+ganrqXDQ7iaoIeRrcDov1oXLolb2Blyh5C8HxY9DKqCo02BpSB4rKkcv8cpLRBw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073804;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=UV7miRm0cQ7Ca5lmuvZwM+B6Qm3HUwsuVmQZfzCwWlo=;
	b=eyGiGRydrblUlGAv5oLyrpceC5aBLJ9m7QPzlYq0j7+S5EmHLHRE9KVsDcKyKcOlBgye
	 Nl6gcTpNHYBscP84LIBkrfgw3IATCkRgTCU9uaLHCDVLu4WwKDeqPnY7iADpPXJ/NO3Jj
	 76Z6Mfp06eyn0x41zqZdTWogxszDEuWWizjzFiwaW9khdt0OSzmkxKQfF57SrTGLbf5E0
	 4nvcPVvq5nSmDj3W5td0FZAKM/SGIyDBl3L+zyYVGlIQzv9kUGuie953XuK8yQC2XqQaT
	 1xiyJHHTSpZmum7fkSmzIg1OD9M1eq8iyw3puBNYQC38+8HVrHinf+w3khH03hkP5fA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Y9jeGLfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=K0LPbzTj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8A56AF8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8A56AF8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Y9jeGLfg;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=K0LPbzTj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKwV5b3812116
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vj6W0qz0lVq
	cEFgFOyaDJXDvnQ++m4swtMz3IhnTtyc=; b=Y9jeGLfgVPrVwLkuZoDPYGSYOj5
	/6n1ct6B5PQWb3R3pWaxEWxF4MHf/y1DlIWt8iFRk0s/uG+3knguhIpGPzd78gLD
	hc3MmhgrWuRXDqEeh7qMYGQ5dpKmPp6VY0vEuIWXKP/93iQLQjPUpFkA7hkFceWT
	i5TghmvF1bHBm8DMRV2qxHVv5rw08cG1ym5yo3cmZeAjYaa9XyM9KYrtqE4BIIkV
	lP7k7oRqTr2zuTW/dGhC/Y5yKlCSDJiwal1QqYKbLgiJrlU8plH4zSday9MwzB9H
	7ZwNJUsQn4vDF3kqchatNAHQAb/0m4W0O0pLg+HDFOCCN+NtD+lAP8leb5g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2hx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9495c71055bso1088903985a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073801; x=1796678601;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vj6W0qz0lVqcEFgFOyaDJXDvnQ++m4swtMz3IhnTtyc=;
        b=K0LPbzTjgalY51KKsDX6C54c39IwfWfUXJXPH7Viv6VuBDYH/A8ElTI5qo/N2EcsBM
         EBWwb7lPRBZWa5Y65vEHXc67BmFsJ4A/dlkrBN4IFYNW3W/0w8LT3sdG2i2bWE1cj7Qs
         sn3x2kVue24G7C+sKyEdZOkCu2mxollE6evZvx/XetpwJhouizIrJvjO27ZINk/H0ja0
         9Y7D9x46aFdTErbq/xcZLCTOQHaCHKB2KMcDqSQkCDIEaLds8Z+hZqGCntZ+AqjztMKt
         ev4BolNaVs9ABWc0+fSFH6N5kR6DRxn53qnbnAMlwXm2G5R7+gWtHkKipNu9cnMj0l6G
         Gnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073801; x=1796678601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vj6W0qz0lVqcEFgFOyaDJXDvnQ++m4swtMz3IhnTtyc=;
        b=q85qyNAAmagYlFFQV4x7UwcNWEXxjy8KoHhCG+aF5q2KPLayWKPPP8Fw8G/2SpHYJS
         zJxq98XjI2PN+P+DfpIsHzMhplX57cd/FDvDAyqNERfJqQ89XQNJoR0Egtk6jY5JvHB8
         IhqTQ4L/uIkmpO9Lvei99SXPo1kii8XQDz8946k3aEMiOls5S7nBTZq/c0wmIbP9s5hJ
         OYR6dEXdkAQizHfw8X3GeuiU4I89MqmRaVx+szBg54J1Jrf38SRWgYugG/clWJV/xtmH
         kiMoj3NVr8bPuXP4qsWzl0SuMs97Vvf0SLdiEC6uFwR2XJ9CH650bjNTc8g14Dnv438h
         n5yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEblv3+TdeZJn+MFwNsChFSETIGNXY8J7rMCj0b1Ugug/5YVt8HojvEY1au2UMvYveUbkBEKScFR11o@alsa-project.org
X-Gm-Message-State: APuU4Z9JDeRd7pNELNd6SkVAVHq/XGx7z873U6IPZV0iojXnRX1eGxfU
	oGOnxCkA/FLt5WTjLsM79v9aZNNX8mBmPESP5D4wxWvD2pTi9S8DOs4Gp0B2xsEeU6o/7zuH7dB
	COinSp/yuZ88DDAOy+TUXvTlwpJAIlKrX73zLKX3ZT+trTuu4WV/KdAhAGijLI/FMoQ==
X-Gm-Gg: AZFdTZdm1lTfc7koN0cTqq6Czsg9DK/jVSTZ1e0coJdTCPJcfrsGSApDknPzOb9i1kM
	gZFCmxisflZWhc0y/gE2rbvQBZxwYT7Pu1bXkDn7yuwpZKbsDq7aecN2Vx0YUu8Ygfi1aZ7GmIR
	HGjM5toz8UXqN3DnI/p3ThnmgHPDIAoQPKy42mYNK3hcIzwht8i0bDEA81evasf0Ny30lxYH5JF
	kqgLW5pmFHJMia2XRevimGjbcWq0sJzKBPAJKTJU+RnkMWzmSlBda5hlzULBfkJV4GeAgHsFRIb
	NW/dEP2PKgPD4Jz8pbq8Kz4yrghZChhyMBoKxMqOKtAPh2wxKAvzj/noWbz1wyIOTwnVj6Vq5YV
	4BO5ql5PJO9bKRIFMkOdcN6ezW1dLijd6Fi3iCf5Y1EFdIdLTkcGYEeMmPHCb27pP
X-Received: by 2002:a05:620a:3726:b0:949:66eb:77eb with SMTP id
 af79cd13be357-949ba827b33mr6464580185a.10.1796073800499;
        Mon, 30 Nov 2026 13:23:20 -0800 (PST)
X-Received: by 2002:a05:620a:3726:b0:949:66eb:77eb with SMTP id
 af79cd13be357-949ba827b33mr6464573885a.10.1796073800039;
        Mon, 30 Nov 2026 13:23:20 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:19 -0800 (PST)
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
Subject: [PATCH v3 06/24] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Mon, 30 Nov 2026 21:22:40 +0000
Message-ID: <20261130212258.7376-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de949 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8BcLxyYYQ9y8
 Q1K0oh6Y1LFe3JM2XcWZGgjc/PgcMGyH6JWxcQpjRhXBcVxVYlbM2XYHhH5iz4HsUR5X1BfWDlx
 UOJsABkgxbqMI+Iwn0p89H3oSuefYb4=
X-Proofpoint-GUID: bk1ZEhcIwq2oYDcUtIa-f33GvIQIPJpv
X-Proofpoint-ORIG-GUID: bk1ZEhcIwq2oYDcUtIa-f33GvIQIPJpv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3thE3y3BGNKo
 kH+j5MJRQEFzYGJVz6GpjuS3tAouQGPVxyn4vXZpjbXYyr1ZiMVb/WchTykFxpM0daR52Z2kC1g
 07nGc1A74fnMtus8OvMfL9ySfstqB9f4nfaaCEaX0CrKtUGD214ILLDkkSpw6A6SNGmz75Pa14v
 /PpGS4jOY3r/tL6bq2JrhABTDfhUQ+xwHS6mqbmp9az4JMq4fsytR8yU0u91CCJFMuri1xhmkIp
 /Om4Shr7JV1rK2vwU1SnBrVG7njXl7I+ZbPSDiQu4TvZ3cjjZotzi/R+tC56Xiul+VBQLNmPnrJ
 D1wcZneohEqMCfkYleJgJeOt2k0AMsoSf4900J3pgDIb6Kg7FM9rDXRNcxB27jg+Zfp0E3GecUx
 GCalCzkYvrL++T1lKNJRIO1A0FRWU1G7rA+VKJb2mXULSc7qsljXgeTMlXKt7Rt9gun8B3XIXpY
 9LKKgiw51OV4GFeQcHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZTDHDIPJC73BAFZHSFJ5K6PW7N5JQGQF
X-Message-ID-Hash: ZTDHDIPJC73BAFZHSFJ5K6PW7N5JQGQF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:50 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZTDHDIPJC73BAFZHSFJ5K6PW7N5JQGQF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 95 ++++++++++++++++++++++++++++++++------
 1 file changed, 80 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..91aa004d7137 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,27 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, 1,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1804,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1831,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1870,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1906,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2154,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

