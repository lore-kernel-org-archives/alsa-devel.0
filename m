Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0652606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NqJkFYis;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZzYgzNxm
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2315B603C9;
	Fri,  4 Dec 2026 20:45:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2315B603C9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413546;
	bh=dJV7kNJHJAWPegLT/aaF9jXZGviWhBahVxFhw/Dt01Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=NqJkFYiswPQLsftmXnR05IiqWBjl0yQxyjd8VGpirf93DNg+W+B+ZHTivRXKCU+ih
	 AXiEZB2+HSKKeE3qW9jPs/2DpSjabJ+6/U1DTwrTQ4HdMam0xsf6QyoIlmI6edIR3j
	 eoh17JObbELVpSK3nL0fSimUz56Ro/cINzkdjGdU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4CBB0F805FC; Fri,  4 Dec 2026 20:41:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 77AD1F89627;
	Fri,  4 Dec 2026 20:41:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 954F5F805F1; Fri,  4 Dec 2026 12:31:48 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383906;
	b=lZeTdUcOHHTyUnJIzzgZX5OXixZALEcut18+SQ4EhXpOSoMlg5f9lOuJYLMCjGh/O0lU
	 0JslhM/EErv8nIMUridN8ty1nXae4dws/f3o300A8/xPLAa0rlJbh6eaeQtu/qo9yJfKi
	 BR2kv2rzRhV3qqCwcuv3SCL1LgFW40/jwH/P+M+NWyVckpS0wlQIvhgygsugDmnkXG0jD
	 apBsVPWJULPdcxYbOY+mPlbwl4jRAduvpEfFCXuk7ADjlKzuJhn/kJgK/0CZgfKOZJ+kU
	 cZXtDLJ4M16epUje5lAvAn9MveYlJQOx/jjAMjjS0g4kx1p9h0PgtEBuk8jbqttiI5g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383906;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=dJV7kNJHJAWPegLT/aaF9jXZGviWhBahVxFhw/Dt01Y=;
	b=njT/jiD1xfTtJDYYyZBQxu13q7ZZLFeFAiD+SZiwxj/1UYDWLOvl+eNmTa10j9QFIMf/
	 fyJgcpobKV76Xs/3CKqyb6z6dPh/QWAuH6zFRkob4aPWvX/BAKtXOOXqkHS1/bOKTMPWk
	 jKeE6aa2St1Gcbt5pOav9kwuENYZOaMYioRWU9gts+FYLcDrRKqCv3Jf+PJLFkuMei4UP
	 Lm/m9TBWp/3Ax0TZnuy8Suj1mYuNjv5cjNsStWgxwbSR9yHS92XKt8REQT32Ci06/WRKJ
	 rWsa9O4qnamJpN9mn1Xo2a8YKuaOaP2+flOwzyDYhAy6pGMi31dTrFK/Nbce6j+PY3w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ZzYgzNxm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5AB1DF8012A
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5AB1DF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ZzYgzNxm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BJ7pd2325823
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Fd7VeBZCLob
	3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=; b=mNkWPiBTPrb3RNYrL1aKKYwryqS
	JiT1TmEDRMC4L3QE2537gcCTQnWRIEy2hhTA21QvDS73RtsnV7jEYoJyo7DGh5Fi
	NnYkAiEHy0JaVAaftWvY2TQw5n4IAYcYriNg4Y5jgQaWit0UefD751YFvngETJTW
	rv+pOEOYAgyH81NU7ho+pKUquQt9CH4rBYCgqH8HE8fBFqMIHkr1BI2Pgv0lIcIn
	9o7CMhWQexstvILPHQFRo+jOpmRbctrzAGXhcKoBJkzjqnNyyO+nDuldEir4gvbn
	9UvpL6yx6Ihhad6Krru/acqueok71u3j3CMe43foa+vpaC9pvt8trJbpgUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh44t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93909014c85so121434285a.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383903; x=1796988703;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
        b=ZzYgzNxmIdKVW/DxTY4mJ/FfHNu4rfUlU3qMoF7OTwCg+UPDsA2xiOkSthyQMreYxV
         cCm0Ghs5ZbrpfipILdhMLUsQYChXZ5NmjWTeDcu9stpWL2Xu1unzDnetczbB93vTvZ7Q
         qpUuOl1WtW//ZtSNQRLOhPZwVO0VSge9XerLYLAdL4Ms7lIiy58VDYFOBAPhREQlcQ+w
         9hwxBFqIBNBdyytnYpjt6KVRJNRZUXLPLrwq/ixPqYxNAMseEq30ofFj7/hxO3dPNfUG
         jgX6LTn4Wi5+cSkPYzOJgxgt6c8y3ZNeW39h4Gls/c84eazUtIXPzul3bMFJfS3SUGZ/
         r7Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383903; x=1796988703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
        b=2mvApUWjfLBe2q3wAVf70W3KCF3ipvhQJERW+lNL4ujGRijYv2kFukcRy1omTcLJOd
         8K/Q+qZe2/4Raq93MYIxCF60VbaCSxi3oDESjKy87axv00DnZuFE94tImD5vnRiiATCz
         KwowMCK0rss0pgRqs2e3gsVpxCYf4w18ccbyEfMcbolvkABNZpx1D4OuYYWLZ2MTnz5q
         ewDGKMYHeFDW4wI1vk3+/JUiMjxkwb+TehuYmRlwYdQ33rEkh8pUrp5hRpJm1izFqnt3
         vev7kmajhKnpYu1N7SchbYBfzCx0R/7yqvYJK2bgJcdmOqLmqWfz/++QFRXJwoZ7hvvl
         Wn1w==
X-Forwarded-Encrypted: i=1;
 AL+hErEA2LpIsYt91+SNdqBsOb3BIHufX1N8wygP5giyh43U7NagnpL5ASPu26shAzp6IuihkJZIRP/X7YzK@alsa-project.org
X-Gm-Message-State: APuU4Z8hTeDHLCl+m9bchL3ciY53l5dJhfSB15ZhPZ/L4WM3zlKcLStg
	PME73vuXqI0onA64ZhEVAdCiwZuLJZU0mBvInANrzn/knhGgr9zzS3jekvykFRs5UW5OLKYxPng
	XUaET79NX6cYtU2X/3KFufCLHLLN6t1hukJxg6RiHiZTy2EPpErXNgfCGYWKMox8LfA==
X-Gm-Gg: AZFdTZf53kaGBLy/PGQg9gUcW7RjO5ZAYyeYO85bEmVFgY69BZy+JX81YRqlDsJ765E
	51q+ruUWe2HOBWLcuPnSwygxS/quq4/XCG/Xa+zEqDMqMyvierz/wh7dE8ESwpQuyIXW9275QMb
	VuxTW0+n1ypA5JT/hckaOdj7dPB6yW8HfmBTd1WsvJMLjuZ1sU9mrThlnfIzwBcsOGvmseFzhkD
	N6egPb/sfWi6smvajZYDHD0U0WMdbp6yDooDRhTKrPC5b6UXmOsDkA0NpMHDxLaUv33CeFIb2q0
	Ka9mbBiD6qJGX2agkcr3cwR4qxPGonDwIZrO9R04xsTVv3GgwWIbFCLQMayOY8pRi+hWS/9a0u1
	502gxEUxfToGbI7V2LLUgbFshEIZQEuHZRxQPitVL/XHz3hmQ9kYbzddfS0uz0w6G
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-94a82dfd355mr215852785a.56.1796383902668;
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-94a82dfd355mr215845385a.56.1796383901925;
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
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
Subject: [PATCH v5 13/24] ASoC: qcom: audioreach: add speaker protection
 calibration trigger infrastructure
Date: Fri,  4 Dec 2026 11:30:49 +0000
Message-ID: <20261204113101.1141644-14-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0L-D39M3btWxdzYaM29t9SC1jq4n9bvd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzeqhFWJXveTs
 FgNNcaUIKtepjSAxBXeFWH3+i4vGuWEUPSEx/tNegRVixEAzM5wdnBupFqZBHOeeamgnAZNKkuh
 zi/7wF6PfNTaIgq+91W1u3HO0c6KOHg=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a49f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oKUF8eVsNXJyzI7buDYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5NRwsxKEmSYP
 YmJAc0uFus74ucTxbGDITopo6bcgic1zQlpZUi9CNjC7o2ZcAITTccEP4CpGXVnUhv8Ak8q3DhT
 x34X8WmsRIjKlGcLl0WzVQokL/v//WRss08vAww/YuyIuKyfEtzUMa7cJyN5yJaE03eWp7OM/PR
 KBzlOHNHmjGXDV2/qWgd0YO7Nl/GsaVsGZ8Ts2T54hYzfKBm93+bOrzjHRrtZiZJO8fswb4S0+Q
 8TrX3fjfQqQEYxmICPoXpaEGgWDqqqrKqEoh2rdbNnOXkveK6SPLG/hnxAu/RUpX/xnPRd25GrI
 j1wKfkoEiikrg1a3ZCVQtWM0NU/n7ZvoC39njbOYCwNmuS9OOow1R5U3UXotAKgQ9Q7btkL3jhv
 FQ7kw5W6UaJxtTcztgoiYLsx2xubevAEOUDS4aGxjdZ+MHGYbyM3uuC5zeTjt6ujFLYOcACqM0T
 pQB0BgmD9Aq42F5KXVw==
X-Proofpoint-GUID: 0L-D39M3btWxdzYaM29t9SC1jq4n9bvd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: X2DLCWAPA2CRZD5GSS573SSSRBYQBS6J
X-Message-ID-Hash: X2DLCWAPA2CRZD5GSS573SSSRBYQBS6J
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:19 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X2DLCWAPA2CRZD5GSS573SSSRBYQBS6J/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Introduce the speaker protection operation mode as an internal state
(default Normal) and a write-only edge trigger to start a calibration
run:

 - sp_operation_mode holds the current mode;
   audioreach_get_sp_operation_mode() exposes it as read-only status
   for userspace kcontrols.
 - audioreach_trigger_sp_calibration() flips Normal -> Calibration via
   cmpxchg, returning -EBUSY if a run is already in flight, and arms a
   60 s watchdog to bound the armed state.
 - On the DSP reporting terminal state for every speaker, the mode
   auto-returns to Normal and the watchdog is cancelled. The VI module
   path uses the current mode on the next configure.

The calibration run is edge-triggered rather than a user-visible mode
so a stale alsactl state file cannot flip the DSP into Calibration and
nothing can leave the system stuck there.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 91 ++++++++++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  3 +
 sound/soc/qcom/qdsp6/q6apm.c      |  2 +
 3 files changed, 82 insertions(+), 14 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index a187e0b13633..be37681f467f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/pcm.h>
@@ -13,6 +14,8 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+static u32 sp_operation_mode;
+
 enum sp_vi_cali_state {
 	SP_VI_CALI_IDLE,	/* Not calibrating */
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
@@ -1456,6 +1459,65 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+u32 audioreach_get_sp_operation_mode(void)
+{
+	return READ_ONCE(sp_operation_mode);
+}
+
+/*
+ * Calibration is edge-triggered rather than a user-visible mode. Guard
+ * against a trigger write while a run is still in flight, and bound the
+ * armed state with a watchdog so a trigger without a matching playback
+ * does not leave the system in Calibration forever.
+ */
+#define SP_CAL_WATCHDOG_SECS	60
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
+
+static void audioreach_sp_disarm_vi(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+	sp_vi_r0.armed = false;
+}
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		return;
+
+	audioreach_sp_disarm_vi();
+	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+/* Finish before writing the mode so a trigger racing in cannot be clobbered */
+static void audioreach_sp_finish_calibration(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+}
+
+/* Release the delayed work from the module on unload so the timer cannot fire */
+void audioreach_sp_shutdown(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
+
+int audioreach_trigger_sp_calibration(void)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
+		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=
+	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
+		return -EBUSY;
+
+	schedule_delayed_work(&sp_cal_watchdog,
+			      SP_CAL_WATCHDOG_SECS * HZ);
+	return 0;
+}
+
 static bool sp_vi_cali_state_is_failure(u32 state)
 {
 	return state == VI_CALIBRATION_STATE_FAILED ||
@@ -1506,10 +1568,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 	unsigned int i;
 	u32 bit;
 
-	/* A payload with no entries gives no new information */
-	if (!num_ch)
-		return;
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1566,14 +1624,16 @@ void audioreach_vi_calibration_event(struct device *dev,
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+
+	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
+	audioreach_sp_finish_calibration();
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 uint32_t operation_mode)
+					 const struct audioreach_module *module)
 {
 	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 operation_mode);
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
@@ -1615,7 +1675,8 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg)
+					    const struct audioreach_module_config *mcfg,
+					    u32 mode)
 {
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
@@ -1640,11 +1701,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
-	audioreach_arm_vi_calibration();
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_arm_vi_calibration();
 
-	rc = audioreach_register_events(graph, module);
-	if (rc)
-		return rc;
+		rc = audioreach_register_events(graph, module);
+		if (rc)
+			return rc;
+	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
@@ -1668,7 +1731,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1760,7 +1823,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+						   READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 062727d09612..9f1ef0a3e510 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1113,9 +1113,12 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..6494eb80f089 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,6 +950,8 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
+	/* Release the SP calibration watchdog before the module goes away */
+	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

