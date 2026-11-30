Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6742606A338
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=gV1z7DO4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pw4Oh5zR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 08B6E6044D;
	Wed,  2 Dec 2026 11:43:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 08B6E6044D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208238;
	bh=onXYMrwGB+xWd9qO2l5I4iz8FqSnRM4dxrD6acrYlNU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=gV1z7DO4fIk6RI+ymRVZrhbQny2VOwdikXsrJTGRl3hkAVH8PLd1SR0InLAkz9UET
	 rmqmq4txUYeVi2S9Z+AA7B2CI8uEPQYgqz62z9+zou4R9cOlhaj2MrYX/jzoK0SDtf
	 lDVQJMAmMKgj+vPQT3hvGMVwgaF4ndkQSmtL/XIo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D42FEF898BF; Wed,  2 Dec 2026 11:35:41 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C57E3F898C8;
	Wed,  2 Dec 2026 11:35:40 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8C791F80525; Mon, 30 Nov 2026 22:23:21 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073796;
	b=j3uion/PTUBZV3vf7NXoc8CP6Mx2UBHpL8anMvZZQZ/yBplzzz+Dg+INwwfnsPFHw9xi
	 oMDXM6cWowdMdNXrnkNv8HWQB97qulpI91zRK4l7CDY3z1wavg6GlKpzHp8AYa1bVRb7Z
	 HLDbjomVZEhgu1iLQa2k2DvatqePOU01a72Mt0qZvkC28lRmWHRdPYvZcY4nhaI+gSuLr
	 d+ZsPO7PgCnYYdUUfTwQlG79iDEuc8VPEzRQA+3FVlyjRq3XAtdO+khA008kKjh3X3CXN
	 1pX5ewcDNccrRm0DxxHRHSahLghfHOFrNHfAsBIgevnZelTdtymAdBHwYkGeyP7jZgQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073796;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=onXYMrwGB+xWd9qO2l5I4iz8FqSnRM4dxrD6acrYlNU=;
	b=lZEdHnhatSXZZfTpGIa3vCsN386Evy2WSfSZdmXBwqlfWtZb5NnB9N7hihYEhzMLgbuH
	 LX23cpQkJc77ImdP0OQbk1WCv/FtpE4t0kczwPF0zQtJ0lpdeOEzu+y4P9O7PwVazv1Qr
	 P7B8By7SX3X+8vpHNsaxIN8w9cLw3Q87Eqb5LVHiWTuyXfUoFnwZkclrWd2in71Ka+DxS
	 FgXXwTUjc03kIibhwTwiH2AEmdSmqoCCIa7NHgeQjL1TNx+iQnlcSRnM/iDOG8yJR1oCb
	 zq+SB1WfEQQ7Jq3B2zpsD6M2QgvIV7Qc2CoP/XPATe0owgts6iV2UUCKH/+KRXDLQ4A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Pw4Oh5zR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2D6EEF800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2D6EEF800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Pw4Oh5zR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQMCp3186523
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO
	4nQe/9dA=; b=ezkQE6c9CBIENlnpYfxVOFq25Z+AORBG7j17PMO6hPWO+x0KwU0
	e2Y3ueh6ycTtJedfvuwn6xCk25yERs2CqFSyfUmqfaM/c2ybK811drYwv7tTQ+0O
	lbcDBS1iDFHPwmyx7BNQputqJInwJ6uvUGo1eEgHr392KiJtc0WMWsWEfa2SPNOo
	yqIUc35UU8WqkW72EUI0N08rm5HFLrFPa9zO4WZC7Qat0K41dWvA2pv3cY4Ukesg
	AUiM1Ni9mhbMLXtblsdeSjRDISTdViEGw7ppDvFjTvAQJY1Qq3zjLiJEN0mHWaLc
	LaGzaRHHrEK2adaN9cSrLCUG1WUo5tO0NQQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:11 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92106c98714so205189626d6.3
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073791; x=1796678591;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
        b=Pw4Oh5zR1R0FkUJlx7tY/R/jF8XUbHTX+LaqAfOVtcCYVDljXslS0zRB5GVdS6va1c
         PHr8jTMWrz3a2afaM/Ua61FISp95/x9tzSphyIpUFMN4x8vGNMf3XSUZY1yAJlmt/ZhN
         iFH5EbuzQ+aaoR8bLbpzCbkLcPzdkZplDSO1M5b01miu6EMAsPRuedVo6dlEwAkSFFXG
         yF5wU+jOvXWBwPnpYJD6o7+zmDuTFRHXO7jPcnW80bVY/2uG3F6ZeUqJeuhpuD4BhMiV
         ZAPpozdDDimb8tC353HV3Fpd76xgNFq/M59LtKC7lZyUwhMaROqUWn3Zl+dkabdy2PtS
         Di7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073791; x=1796678591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
        b=fbq7U9pK32Rhj6ANru2JumgcTJsrvAXNitaXI7p4lWPJxXvnkZj0BK8p4KZKyGPjEg
         K9cypMwwbo57QSSXWL0cbb+eeEXhjhlm1lRwSWQDHOxBmgWNZaypmyz3xBh40ont9EfX
         /8ErMSbf0E5F53GjKxAdsY6DG99ZjGrXulH+U1j8KtQAkWJff/f0Rqbduk93ERU3if2a
         v6aTfK4vNNIuY1+OPw4gvvayQwT7NUE3H6xKf11nmSmPJVrFj9UOuKZwf71eemNLCbjL
         P5gbnZJYTaJuLStdI+lBvJDc+lBYc2Nurfv8Ezvgy8fkrFMtqMzX1qL1ft5AzV7GX6ue
         kUDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEK7sPeFTHw9n6jzI3tEyjwMVofZJ9j4xSIobvP3d37CnNLkM4TV4Wb6LxiIdtV1ti3+2r6kgKG6a6U@alsa-project.org
X-Gm-Message-State: APuU4Z+LNCiXZPv7YLr4BwNXSG6czr9xQrmJb/mhzxOCp5dvYhpxLF+q
	b7WCrMp99QsPhKNr7Fd0mtgOtVg+kzKIIMwsDw94i0o6SxUHewMN64EabN8gEAndqcl3x5bCrr6
	6qEom5CjTJgfwsbQ0aldM3Dx4QBY/wt0Jp9rEsIBbrCAiSeiWSP/c/xPMUav2qMSo3g==
X-Gm-Gg: AZFdTZcJeXSur/Uiwj2ZbqcyMhiHfkb8vajAtumjbHWp68vfikaEn2C9fiPMnfDDtl9
	GXfANDz/ZkU+uAGcfK089zCbyul9GE5VIwD5t4iDiuC4nYzdCLtTRuHFZzJjm9NCO/AHZFW1DT3
	CBo3ZWVW1c4uIXGvKZmLH3K76yp5fBpZaISpIIAsulgbvPLG1g16v5b0zKihwaXZgEi4OZdN2j4
	oFl8gTBGb4OeZ/bkfx0jklfjILht1EkDXni/49yTWp7drNssD8grTlzCPAOQw1quBI6hoYXjwyG
	rU5nBXas+TxE7anrvrpJDY30HVHEyHBM0icRcLtWiqwA8VO6Tez7VPc61VjF6UsjJ9w4QXK+CTa
	HbU9/p1cH1xPOH4RTlfCFi/D87u/AY7BS7SXaDshHVIYLzmvvHPXDD+dMXS3Do8zg
X-Received: by 2002:a05:620a:8702:10b0:94a:168:aa94 with SMTP id
 af79cd13be357-94a0168ade2mr2736201485a.19.1796073790550;
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
X-Received: by 2002:a05:620a:8702:10b0:94a:168:aa94 with SMTP id
 af79cd13be357-94a0168ade2mr2736195385a.19.1796073789929;
        Mon, 30 Nov 2026 13:23:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:09 -0800 (PST)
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
Subject: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection for
 WSA88xx
Date: Mon, 30 Nov 2026 21:22:34 +0000
Message-ID: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyK9BQ5z6TH/y
 j1qyDzTsAroedWNfLVB0i9IxQ+sygMTvfB810epvq6QWxI/lchK4sJ16oSMH7GQtpf3dVsN2egE
 cQFZnMlpjoptv4iQcfPwbPkYjrxqlys=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de93f cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8
 a=olLT7kOCJqeWAwkjLx4A:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: T4-z03lEZfGJuYnp2wk26rqNUTOSFI_A
X-Proofpoint-GUID: T4-z03lEZfGJuYnp2wk26rqNUTOSFI_A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyqBKOqPKTIYp
 LoOnfl9Zf8AoEzRhFpsJQa0dId5EfE7UiXDmbYfQb0IF7PaWTKVfIACu2HqjVwSaRTdiFg2Crah
 jvZCBY4gUPviuw+5F9+eiOxzz+I8U3NFdH3j62JNphBUCYBIjAk9euEKrrmhGhX9sC3v7DFTrtu
 5QBuGDYLZzyJwgEFfjxmj5Vozn+GDvGqoVYH0GZLEUzLwp29q4UKptDDcq9ShXPtN83oRKHO2QO
 PBABOJUhYClfl/Ed62Bxnv72DTT2ghvIuHwJFFSUBU60bKS32jOXojxWMop5KkjGPagjbiyrl/i
 X1pfGdxrJOt8oPSFAhF7Ij93CiKZkIHknJ9dvFWo+YI0geuTmdl64qbImV0u2k6ptwi8T/nYNSv
 7Q0WPRTs0Y5Iq1Gy3kiSjoc5ibWJZk4agL5fZ9DNGl0Zvv/zHs/0JJpPsGhA2LKP5VH81/t9AI/
 8R15XYqjw8YJhX8RlJw==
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
Message-ID-Hash: 2W7F4LZ6HPPNFXOVNU6K5JFU7WUIYRMW
X-Message-ID-Hash: 2W7F4LZ6HPPNFXOVNU6K5JFU7WUIYRMW
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:42 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2W7F4LZ6HPPNFXOVNU6K5JFU7WUIYRMW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the core
run .hw_params/.hw_free and stream events for codec DAIs of the other
direction. The V/I data never reaches userspace: the capture codec DAIs
power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

How it works:
1. The topology puts the speaker protection (SP) module in the playback
   graph and the SP_VI module in a VI feedback graph fed by the WSA VI
   sense ports, joined by a control link.
2. Starting playback on the WSA Playback link also starts the VI sense
   capture (8 kHz, 32-bit, one V/I pair per speaker), so the DSP always
   gets feedback while the speakers play.
3. Calibration, once per device with the speakers cold: userspace writes
   "Speaker Protection Calibrate" and plays silence; the DSP makes its
   own stimulus. The VI module measures each speaker's resistance (R0),
   the driver records the amplifier die temperature (T0) with it, and
   "Speaker Protection Calibration State" reports the result. The mode
   auto-returns to Normal on terminal state or graph abort.
4. Userspace reads R0/T0 from "Speaker Protection R0T0" and saves them,
   e.g. with alsactl store.
5. At boot the saved values are written back (alsactl restore). In
   Normal mode the driver sends R0/T0 to the VI module, and the SP
   module uses the live V/I feedback to keep each speaker within its
   temperature and excursion limits.

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps" rework
   with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to 18, per
   Morimoto-san's suggestion that the cap is just a placeholder and
   should be grown when needed. 18 is the exact width needed by the
   glymur-crd WSA Playback link.
 - patch 02: expand commit message to explain that V/I feedback never
   reaches userspace; the capture codec DAIs power up their SoundWire
   ports and feed the DSP via a codec-to-codec control link, and the
   per-direction SoundWire stream runtime is added by the next qcom sdw
   patch (addressing Pierre-Louis' review).
 - patch 08: drop const from wsa884x_tz_ops to match the
   thermal_tripless_zone_device_register() signature on configs where
   it is not const (kernel test robot).
 - patch 18: use div_s64() for the Q6 temperature conversion so the
   module builds on 32-bit arches without __divdi3 (kernel test robot).
 - DT patches 22-24: pick up Abel Vesa's Reviewed-by.
 - Rebased onto next-20261130; no other code changes.
 - there was a discussion with Pierre about introducing new
   multi-directional soundwire stream apis, I will send that framwork
   change as RFC for more discussions, I dont think we should block this
   series for that api to evolve.

Tool use: an LLM coding assistant (Claude Code with Claude Opus) was
used for some of the patches in this series, to debug the bring-up and
to draft the code and commit messages.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur

Ravi Hothi (11):
  ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
  ASoC: codecs: wsa884x: add VI sense capture DAI
  ASoC: codecs: wsa883x: add VI sense capture DAI
  ASoC: qcom: audioreach: run VI module in calibration mode with
    per-speaker events
  ASoC: qcom: q6apm-dai: add S32_LE format support
  ASoC: qcom: audioreach: cache VI calibration results per speaker
  ASoC: qcom: audioreach: add speaker protection calibration trigger
    infrastructure
  ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal
    mode
  ASoC: qcom: audioreach: send static cfg blobs to speaker protection
    modules
  ASoC: qcom: audioreach: add speaker protection mixer controls
  arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

Srinivas Kandagatla (13):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
  ASoC: codecs: wsa884x: register the die temperature as a thermal zone
  ASoC: qcom: audioreach: add control link support to graphs
  ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
  ASoC: qcom: audioreach: add live speaker temperature (T0) readback
  ASoC: qcom: audioreach: add speaker protection calibration state
    control
  ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE
    link
  ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker
    protection
  arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
  arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI
    feedback

 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 ++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  18 +-
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   7 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  77 +-
 sound/soc/codecs/wsa884x.c                    | 165 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 819 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 105 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  42 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 313 +++++++
 sound/soc/qcom/sdw.c                          | 232 +++--
 sound/soc/qcom/x1e80100.c                     | 100 +++
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  32 +
 sound/soc/soc-pcm.c                           | 136 ++-
 23 files changed, 2150 insertions(+), 142 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
