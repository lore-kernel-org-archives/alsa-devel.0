Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DBE606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=p8oRh3ap;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGs39b2c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWujVHEH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 489046026C;
	Wed, 16 Dec 2026 18:10:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 489046026C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441040;
	bh=iwU39QlF4/f7wz1uRCuQezQmEWZYwgwzhwlha5kR+yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=p8oRh3ap0rFuVFat/LZi8s/ycyMsLb8BXrsEpJcg6Vh8oGVMaDininjQ0d9YyQ1+p
	 iUksR945gy23Sk7ycxri2vkjlY1Su1ViXApnw2Xbo/npDXD7O95ebpqVAXXoO9XeVB
	 rvBjgxgXthfrSpdphP+rqr8YUdq3at0k1wxNTNGY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7CDB9F898D0; Wed, 16 Dec 2026 18:04:13 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8C6C3F898D5;
	Wed, 16 Dec 2026 18:04:12 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9D18BF805C9; Wed, 16 Dec 2026 09:04:17 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408256;
	b=pbPy6cBDzDGPsYXgLeC41Aqth4ocHSvY9vKpWysG7j527vgiPb865eOPQ6/Y9nqfJ4yo
	 IlWCnCCLzXS9PrxMFjcZANdVGXbrhajb/RSJufd6hJhhCcamCj5JrkQt3b4SzECKB/jUh
	 XNeNQx8W2CJXEiaK93KidJOdQvXOCf5neuSgP8qUKH5iKPnLulBp58QjQmT08uyMTfUat
	 FIG8j4PWFVjiwoRMqCzJGbmjbJLhIxjEzsXlqOUQ3l7AV8gs86tnW6E13SJirZOf24RNa
	 yaGOMIdMByUTtJOIsdfXuC8wUP0yb8t/giCwjwBFfFwXVuoD9GNWtfC8tWGBMsHW0Iw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408256;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=iwU39QlF4/f7wz1uRCuQezQmEWZYwgwzhwlha5kR+yo=;
	b=jHpsYJOO93liUuzpOcfcM+kUDGqKtbNRL3frzD45wTY3JFYUsOdiVXXGDG8h4EgTx3fF
	 blBmo1xS+A/MebjNjEwwNE1Cgt8FHYVrGm2/d2tTLPWt0vLa1hyH1txsrb8LqyO8Mw6hW
	 LFpk/rhFDaYpnGtXH4hEp9JsBmROnLxo1H7A3hFtkqOkpDcH8joQmaV0a7zdLiAy9QreZ
	 A1J5yM5miiPUqR/FPpVDaXIz8HdYgJYyxvbA5ZA0SsxadTKt5TIO2FZ+qvEhf5h4C8Dm9
	 MBSZsgVTlbOBVSw4fM19V2m5IYvXCEzhYgglvFRjftzkaMD+DjtavygwWPgwsyXXmOw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=oGs39b2c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CWujVHEH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2F30EF8047D
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2F30EF8047D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=oGs39b2c;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CWujVHEH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7iU381744336
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c85VdtAT4hc
	XEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=; b=oGs39b2c9m6boK73EklsOUjt4X6
	j3Uy++6zsir9LdXCHgxfe3T3c+WdiDamlYXvxv0UHWXg6PJHKn7Q3LS7k1I9Op4Z
	ODmht2KpSVxtvuYkhwMDMu51qfuruf/ru0uEKQofynYqXqfTHyJcBwjBhAWND/iD
	t9UfI4bKFGQnD9KsZZAMk1ZAFLjIhCHliOeScTJeKTE588yVrr4DuFnZURqx+vWT
	oIL4i8pesCJYbWcPMZFmQWMalnfD0Vdp0D840/7VwHBTnm4qBtvhJHFWoaGHuhKy
	+rq8J9yNGZoxaGs3LFx6Gy31epYPJoMAWIfj14SlWf0x4SomSys53/ySoBA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftner-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:13 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9a187274d2eso3755241.0
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408253; x=1798013053;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c85VdtAT4hcXEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=;
        b=CWujVHEHdzD8/11AAnZ/PfXjZZCXtpP7eodk1dIY7vax/3a4S0+++mCqa0UCnPgj09
         nqrdxTDnGrn44gLzcuWHxk3dqf6rKe1hy2RlyhZwLDhPlCJYBvTqXDJ25KzK3TkLmw88
         wB4Oo9ge44k9WOF1flRB0/kUxuS+6fHBdJPm6pPsgrOdkkJhD0EYQC0a2x0eNpj8ljNJ
         TKlzqZz2T/WUxJiN/tAUZ4DNrI88hdARaBRPe5wUPO+irjQlGmv9LxcaUVhFGrXLKC06
         gA+U5QnUh0cL2evnxxUYdKMftiNAvI6YUOXEyor73mEwwmGdiEcynaa9pd1+ADN4U2z4
         ++Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408253; x=1798013053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c85VdtAT4hcXEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=;
        b=0OZjrxVKt+ilwKiPFslAVjXl3hIs8/SAyXApvv1ogLSkl4TzJK29KFc14ecB50j/jJ
         S2EyJmtQ1NGYUvttcLxiYJi9Od/kAFbUtJZ8jnMiumev+YjXcGQKRMm+dZeNtL6v6XkV
         RH/49vczUNUSPkNX6EcC/QElYo0qrqGD5KSObYOy5DOJpSwvCTo6Mj13LUz92zJuBWtZ
         c8urmt3wUmUKa/XRSoN6Yt62hvFn9+3Jp2xwOzOK+E8XFQcFSlvZou8nZaqpW5Mefedp
         7Qo3dy/y/84kaLXLUBYljT1qGmKpwnlrEznK0GPl2ROmafoOxFPMkF5M07svHGyj+S3l
         NJGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFPlD+U7Q8cJf+jWVn1W48m970k5JnNYU/Xooxo4IDKIKuwNcIYlP316DgTf/apHvXWHMemsfEFzHQN@alsa-project.org
X-Gm-Message-State: AB4q+uHsQWvh1jl0HGjMiRI9WxNx+CTzmIagRZx+fsPFbJjx8/oNMGCP
	Oe+NQfTuogS6pY6SC9u2vyCpuFWLIcKph6h42fIPzymbLFxgFlRcTGefXoXojo7IVRI8TwkO8p5
	OlV8TU4R/EPdtLZ9Q6YKkwipnnE3cqPLaF7JDIKzMjFyPnLLLkF/3hemXgXtxL5EvhQ==
X-Gm-Gg: AZFdTZdhSnaUJT1yNBe4f27/IsD7cEQS/+qC0FVGEJCaLsKj27ysaWE2WxZ0aNa8S33
	IMKm2R2DYYRDhS4pd7Bi4QrAX765llEz12I6k3ZShjBEHvdL+PqBuntgRoRGePOzen7dahlutWH
	6xBUiz8CC5aNOwDoPtvp8TudGUrGJO4R2YB1vvb23e/XR2r5aU7s6nJXJXo5/ezY4sbSUapYvHj
	GKYzJDKD1h0T+VOSnonlN2p/dSwv9RLTNlGSZUIyt8BstDZb9+PjaadxZMdVh9rUPaFBE1GAXA3
	TbPSY9+4ZybArENj5bowlGS5vAUjAFCnN6lXX/TEPcO8CPl1puFbord7L9LfjldNHBQDF9LF6u3
	dpf35lSqKZNBtCIz34rF+DGEYR+oqyWheg9/loABO69KzJ04REFeqgOKBnE4djJwUA1RL8I3ZyL
	Y=
X-Received: by 2002:a05:6102:580a:b0:7db:b79a:47e6 with SMTP id
 ada2fe7eead31-7dbd027d209mr1059736137.11.1797408253003;
        Wed, 16 Dec 2026 00:04:13 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7db:b79a:47e6 with SMTP id
 ada2fe7eead31-7dbd027d209mr1059710137.11.1797408252530;
        Wed, 16 Dec 2026 00:04:12 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:11 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v6 19/25] ASoC: qcom: audioreach: add live speaker temperature
 (T0) readback
Date: Wed, 16 Dec 2026 08:03:17 +0000
Message-ID: <20261216080323.19893-20-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245fd cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=jt9GbcDmORiCJNAdx5sA:9
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: CEciIHJ5vVAFknKwDWD0FFJh2eb1gZoL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7MB4Hhay6Vmo
 xt+7caOPKkenm6o+EMBP5lva1lfIe3MP2huKSC2AAd73GbvG5GK1D7bPrMPoc4g33NJb9pGqmVy
 xPjAc0ZANyVTXRoPjV1eUqOzjdSsQwqCDBoVb9BGEhlHxuHBhvsY22ldjMEyaI24gSPdXM3BsBC
 0bq9MGSFSK88bZVd8867VSBVZHNlA1rxTw9Vipv+uMTCh3vpk1J8CNeZeUqxKJj474f+IN739Xe
 NmZzHuiMvxA1evNm4kXWKryxA6zB+Ue+opQ+u3E1nZLhVvxWR+3waR13vMB1ZTpg8M4lTaNRfWM
 Sc9zDVNvKEJIs5pyk+ch53szdrAuzOtvTMfW/u0W+7o/u+RddAO8ZwC64VNzpJpC2rAMXEw9Ilj
 a6m1lycW+2mB/so+ZQnLtUHYcPEOTPq7/m+/qBgBurQAosyUEKSBrVHGc6ETrG7NrOCYvF/inOo
 1+2Gr8WglgM66J7/WBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7o9/JDCXa1JG
 Idqf41f8A1oy8rwhZpIhl9K+BEd4/I7TX0WF6T9sqPjo0DbVuMaXkuwjtwnptMglzPp8ABA0v5l
 IpV6wTjplsJ8hVQHl2Ps3iFLOH9GuKo=
X-Proofpoint-ORIG-GUID: CEciIHJ5vVAFknKwDWD0FFJh2eb1gZoL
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
Message-ID-Hash: XZEX3XMFZZ2TDFJAFIQWDNPVKIPQ3O3W
X-Message-ID-Hash: XZEX3XMFZZ2TDFJAFIQWDNPVKIPQ3O3W
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XZEX3XMFZZ2TDFJAFIQWDNPVKIPQ3O3W/>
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
 sound/soc/qcom/qdsp6/audioreach.c | 68 ++++++++++++++++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h |  5 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c  |  7 ++++
 sound/soc/qcom/qdsp6/topology.c   | 41 +++++++++++++++++++
 4 files changed, 119 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index ce6e807079af..cd572406f63e 100644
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
@@ -46,6 +48,13 @@ struct sp_vi_r0t0_cfg {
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
@@ -1644,6 +1653,50 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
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
@@ -1709,6 +1762,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	bool finish = false;
@@ -1773,12 +1827,22 @@ void audioreach_vi_calibration_event(struct device *dev,
 				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 		}
 
-		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+		/*
+		 * Only a run where every speaker succeeded gives a usable R0/T0 set.
+		 * The DSP reports only R0, so pair it with the speakers' last T0
+		 * reading; slots without a registered thermal zone keep whatever
+		 * T0 userspace last wrote (or 0 on first boot).
+		 */
 		if (success) {
+			int n = audioreach_get_sp_vi_t0(t0_live, num_ch);
+
 			guard(mutex)(&sp_vi_r0t0_cfg_lock);
 			sp_vi_r0t0_cfg.num_ch = num_ch;
-			for (i = 0; i < num_ch; i++)
+			for (i = 0; i < num_ch; i++) {
 				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+				if (i < n)
+					sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
+			}
 		}
 
 		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 3204244e8eb3..18dc90b1f4ef 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -9,6 +9,7 @@
 #include "q6dsp-common.h"
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1138,6 +1139,10 @@ u32 audioreach_get_sp_operation_mode(void);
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
index 38f1bfd751a0..a5468d1c252f 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1524,6 +1524,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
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

