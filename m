Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1119606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UBmndQM8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJJoEwih;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AP1dgQus
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 223AD606E4;
	Wed,  2 Dec 2026 11:59:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 223AD606E4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209161;
	bh=rN4wVyKoQYg/ToSZMzsMJfmKj/SssPYSf2E+OsVm8TY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=UBmndQM8ld7GBxBh2D/L4x1T2D56w7lWt5lHFwCzT7BGutmPiNwbRQtAX5lMDMTL/
	 dAV4lyapCVCBLmlPHz4OqnMjAPqOTWHcvleD9TyPJ6XA4NEPTEfpkuxsxOeKM/mtJS
	 eKQ+KOy7kNzl/X0MdUEXXCtLtqL+Ns7O87l85xzk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 97432F897AD; Wed,  2 Dec 2026 11:40:33 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8A99DF89DCC;
	Wed,  2 Dec 2026 11:40:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DB0C8F805F0; Tue,  1 Dec 2026 13:48:45 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129310;
	b=F4/+9pgXZyVT9RRa0bGyWxvP2g+sworgF1pdSc9f5SFszeHLq+4nZrBhAxZ9d92WtMYC
	 vYKafNPUhk7jJ/gpUOdtQkceP5PcIR7llK1jCY84t2QDxZ/QyyHJoC8a4myLK3F/pqk6r
	 niFqyJ3DVtXS0rfkMt0NeEhhjzIC0CREaQsr00gl3m05BtXzqGW+UVDoDALRuySTgez+S
	 TGmvjt6gHXgmYULQXawgKMRHNpwPsBFA5ICOFyRol30WzgUm6i14xBUKGzumz1YEYFM8f
	 JsuVkR1Q9ROLE1fNkI3BrtrIyTSazlkjdCMacHCDJlWd9xmsyZmrPo/tJuytRfD48uA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129310;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=rN4wVyKoQYg/ToSZMzsMJfmKj/SssPYSf2E+OsVm8TY=;
	b=mZaICEi69bYHmuEHL/+LYVymE/1Iig5xpNnPbeSXm3fUER3EOknCPQrfZ23E09m4Ju3l
	 bxSryjrLC+k0+ikjW6mMQUTO91QU9L+V072Ru8ousGOT0REjY7F9u4wruCj+c9iNcOL6e
	 mhtwkJHLtD6SRzLrjeMkF9DA6D6I5IeRx1ZNRJ+uMyhf9z8RTGuKkWAaR2YkOrjKQWspd
	 2Ngt0IkJfec8igdBVMct9Lma/zIRR6ERr0tr/zOB3dPCPo31lpwm3xJoURQkGnz5LbHbk
	 zqaxhw3rp1ry9+k2UAeyWRxDSd/fLC9oFpoMHKuP9cAMGiWhCLvFLdWJ7YKTJyK3AIw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=MJJoEwih;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=AP1dgQus;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BDD09F8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BDD09F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=MJJoEwih;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=AP1dgQus
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQDWl455694
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=EYcqrSXqj7l
	FIKQnsCl0fbob+PO3R+PToOizoKrYky8=; b=MJJoEwihcs5VXNdwbrnM82BPSV1
	8o8whE1cHuCIjiG3ioN4LyJaEGoYnJIcyf3J0YNQQeMdtnZiuNOJIfD/cPQWhLwV
	asltu08ZbafK5+KGhU9uCq77l67Un1Jll7wl25JaUG74NVEQe8SbtCxYDXj/YIhI
	qQkyx3TDly7hJsskOvV7shHUWtl4Rlf8nM0VZSDc1OIzN3svTUsetw56XPJWYuzh
	AmKv6yh7Qx/Em7CtvbSzp82IxsdW4kTZIzKyOMGMPVvbkibS+1m+b1ssbqrnJ0bn
	WUPBi6bWAyR7ycCqrZ55Y5GQzWOP9l5piIQz3268EHMLVDjgFCstE41horA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1uqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94970ad532bso1102602385a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129306; x=1796734106;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EYcqrSXqj7lFIKQnsCl0fbob+PO3R+PToOizoKrYky8=;
        b=AP1dgQusLadjiCBpNp/v0Uj0diYKRw6quCKrNwD+h8eD3CxHqsuaY4rd5uou3hV0Lh
         N24FlpHt5LX+U9y3U80u2T9lxdX+23DZVDyvLMXbhfEwoJ3yF4WTSbazoM9f8B6htCz3
         2aID9pWW7qwVA5kGuzzRfxKrTvSgQoz5t3M9g0dUJ563xHsS30kIz/oBR45zoJrxCvic
         wJEuxVQrEAyLZP2w1yHMaLOW14Upbfx0HkJ3j/TyGawu0W038SBL9gtW1hV7HlwclbIg
         VZxU48hNev3Xer2gvLdKLLbee3NkXvNG7kxBJPaG1JUat200Hk5UmsoYEvEhI8dm7aby
         5A2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129306; x=1796734106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EYcqrSXqj7lFIKQnsCl0fbob+PO3R+PToOizoKrYky8=;
        b=kbRSDFN1pt8AULTKTFMUi5hWEAddCWF+8PExM+5Jj511tFGYzf+Ojmv/dKGCIetxtr
         ki0jBSk8gTLie6zjYhFdn44uwfhPn+6upltgZfpdaP8TrGvB4UJTg6vI2ym+VhF46o6j
         pyAXRkBpJKoZ49Tjh50HU9QsWMsSMzlq5ZMzaqe5WGxamBLEIfbOyDa8lbWcpmnw4t9J
         iHBwRRFvaYHANVQkzmQrut3m1ONpVNlPITWlpsH7HebRzU4WXUHMlp6QDd4l64fBOngN
         07ONTlFpLP+9itRDDhwaYcXe9/wSX4Vd3nbkicahFsGvoUGc053El89dQQ8btbyO2cAd
         03SA==
X-Forwarded-Encrypted: i=1;
 AL+hErG1D8lwaYf/GSA6s95Nu5pN9bNnzCBTo5P9kWXaVM6J2JtJtxhpUhOR591eWBVuEJghIoso5HGYSdj0@alsa-project.org
X-Gm-Message-State: APuU4Z/1myC/QpZDqxEkUzYfusiyBZKPtfTInAi4ua7GRDWIBAFLuRvs
	zEt+SrTeXG7LDCgSkLPWTR+bPFpF/ajyKWBmU60Mt/KvkhKTTNYige0OpPyO4GccnZ+ZynQCtrZ
	12I4YLZSom5Uj+G/d5AUxcvS5R9fZdDpReq9KHWZZk6hjXyMVjyZcz4PHcuoMAVJTKg==
X-Gm-Gg: AZFdTZfY295S4VX8bg+IDyqWG8BPghua1V5SVmo5xFcKmEwtJF2cobJCPJUlhUFdyKY
	3m1eDkvWEsCOSSv57uGavcB+MFtDRlglG82ivfei1YIQ9b4OGPhbOHDI7nOdxNLdETIwWQ/rfcx
	BUyXTxKp2AnGl1eC08hd4ojnnXJ3R3zED/FAg7M5L9OHi0gUjHTfIqoap0C7rHSM4tOLWwJ38LQ
	gsaAEMuhJN4AwP/C8UpYJ0SPiQ70IfigbRb3gnlXdIc2Hq5htgqi5DZ2WPvIPI6zMj+STSkJs+5
	0itNvxQupwNiVL+0Zjz5YESdyqomFpFtzpizVxn7k7Z0V6MAGcb/p1ijtbY1zXYtvSdGUuxiYqX
	7mrf9hYMdIiPmIHIX3NcBNV3APvo7YqPa5IEv9dFwTHJWAaVoLsUXH+QibpIrpGXq
X-Received: by 2002:a05:620a:2945:b0:949:6f9a:c049 with SMTP id
 af79cd13be357-949ba9e3599mr6749297385a.32.1796129305797;
        Tue, 01 Dec 2026 04:48:25 -0800 (PST)
X-Received: by 2002:a05:620a:2945:b0:949:6f9a:c049 with SMTP id
 af79cd13be357-949ba9e3599mr6749292885a.32.1796129305283;
        Tue, 01 Dec 2026 04:48:25 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:24 -0800 (PST)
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
Subject: [PATCH v4 13/24] ASoC: qcom: audioreach: add speaker protection
 calibration trigger infrastructure
Date: Tue,  1 Dec 2026 12:47:42 +0000
Message-ID: <20261201124753.196748-14-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: GMxxHLstvE78jIzim7iHR6zqXnbrO8Yb
X-Proofpoint-GUID: GMxxHLstvE78jIzim7iHR6zqXnbrO8Yb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX38fFpbBUAAAr
 vgiGweUsnDsDdUpctGFBDdDHleJkHtbFPeGg0ydK1NLF2jsPc8acsxkT9KUOPI4KtXp2ebpOYSW
 Zpg0kwNy8RJX94jKChYzpHksnF5QM34=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1Y5LrLmMiy2Y
 Evw8KNjoxpb91UzGQ/btruNWM2iFNwl9hxF4YkjGJyRzJM8cTR15RAWM2SV2lLDB6byJ9WRXvcK
 nDgmvkg8BkpMQLamN/bjgp8OybNF5kJ2PAnbmx2iGyVnjvs8bhKlTapTstIs9hFN6uTYZJNlaQ+
 yze6yaDTkLoYa4f/Ca9+T7nmx7XWk0buneS7ltxHe+NrAhdAm1XEszLOrVhux+CHQh5DaGiwwWf
 0mzn+nWOgtp/lrnWSF+tHjeI+WSai2axwyFC04b0266Lmsg2SaU4BKbTSsg7mobymmTIxZNuZDq
 muJMCuxymBz1K4cTm5Gw8ET8WMW4hqKksppwt8BIHsfOSKSxSWjJJ/I94PjxLsCnzNHvFv7IJYs
 3C4jG0D5EBhuUHyYYScJe22btHmNFIQyQAo3oI91psYFR1ILIcsjG+x5voE3ds3rXyKBD4EXszU
 y3ERLGgeKmLLKICWxMQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec21a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=o0P8GHkSdPkt1DrcKHsA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QYLDH67QG5GBBD266PEYKBVIK3DPXDJV
X-Message-ID-Hash: QYLDH67QG5GBBD266PEYKBVIK3DPXDJV
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:24 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QYLDH67QG5GBBD266PEYKBVIK3DPXDJV/>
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

 - sp_operation_mode holds the current mode; audioreach_get_sp_operation_mode()
   exposes it as read-only status for userspace kcontrols.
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
 sound/soc/qcom/qdsp6/audioreach.c | 69 ++++++++++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 2 files changed, 61 insertions(+), 10 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index c48ba63448db..dd0b70013a0e 100644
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
@@ -1456,6 +1459,48 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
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
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) ==
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+static void audioreach_sp_finish_calibration(void)
+{
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	cancel_delayed_work(&sp_cal_watchdog);
+}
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
@@ -1562,14 +1607,16 @@ void audioreach_vi_calibration_event(struct device *dev,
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
@@ -1613,6 +1660,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = READ_ONCE(sp_operation_mode);
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1636,11 +1684,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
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
@@ -1664,7 +1714,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1755,8 +1805,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+		rc = audioreach_speaker_protection(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 062727d09612..bb632d3ca0a7 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1113,6 +1113,8 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

