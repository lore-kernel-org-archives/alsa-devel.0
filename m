Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308D2606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=dJeOttN+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6s6Sba+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8670560385;
	Fri,  4 Dec 2026 20:44:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8670560385
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413476;
	bh=6rGhino4r5eb1ZX9rQFKaRc8xzEWr5P6xeh23SgPd98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=dJeOttN+b81EwEWtF6HfVCtM1+TcLtNRwM42sdOvQ4pkMQmPpPZDCuQA2jPjOaRtC
	 1bsv0NjPEhpvGjBeKWpWD94YxRGLAEW/Plc2I0Gp653Xy2g1K2+dOTILO05qs5SIWF
	 X9fpdJrH/OEaWIbS5X0jasmTYWzW52cn2Q2S3lP0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 454BEF80C0D; Fri,  4 Dec 2026 20:41:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 90B37F80630;
	Fri,  4 Dec 2026 20:41:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 49852F805EC; Fri,  4 Dec 2026 12:31:40 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383898;
	b=Q+LJ6xaGysbCTxVizdBzzVCd4kaQ4fALRxrmZCmKYU+09mcKl+LhEcq1jlh3zXDR9GGc
	 kmJOJ0/B2QqL8a1YjTDgkKMGPsDn5hsEZcUcSYg3b0DgvVp7iYLtbNX/DIOuZ4+czyAi+
	 vZQJTp90XTLU76XD2gXOJtJK0fQzXn0PepAu8JSK6S4vUfb56LHZBy4vrAJITLIlqOgt0
	 CpUtgllCk0ze4cfo7OptN8xPdkI5pFtsKej2svWkieLo2TQZZig13jERG0byZviSD/dQf
	 6P8TW4nGXTjCuMDq9dUxxxlY2elvViJ/PabMwGmeDq8wSjXJKTDZ/3LVLqBFJelKfUg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383898;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=6rGhino4r5eb1ZX9rQFKaRc8xzEWr5P6xeh23SgPd98=;
	b=FN1wlpAZDo7dOfH9jPMjeZiHTB+Q5GKLJTVz7PT9ar5O4042fSS7UjxWt/4pJ5HF/OWZ
	 osOgBTJNHQ1I9bf/R4cbdJdZDPKD3BqF0IagB5xWnsnZozBdufb+zxoGZkQM9EKUG6twH
	 mkoh0Kx0wFJgA9OTnqBP+uMPk4M9UbB15qcISx5hnLM+vZJTLw1GgvBEPcnClEFkZSYhO
	 aMpTUZXs9yeha9HLPFD9plIkhJSGDhZZJ50Pcz4zZZ/2lBbzaBNdEOuGi+t4ysieBzikP
	 +/8eEuy9g0thKmhaFgAu9p8GSgbnry19NN/Barf5zJM23Ih9ZbSVy98MTu+J8QS4apw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=L6s6Sba+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7D57DF80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7D57DF80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=L6s6Sba+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIrxr2325428
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qOMPDqhbroL
	MB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=; b=QQC+ZfjgiICwck8iXuolUuRAlE4
	EWlX3TXLLkujSVr/jtGlMpFpVliOkQmGADsYgYBXHNj++o+VJ3NBeFnjNY1fSLRV
	IZwJQS2oxQ+63hh2fxL4U4839Q5NL4K/PaVG88UghbhSPqmhgZq2+5SHMuLWaPKK
	oAJmX1CTIxltXvzRcummemovpL0q2m6zdHZQr5IkDj+x1KsMzqgELtN8DPAzaqSQ
	jWWUuu67e3J/wz7v4Bi4dUWV6ZEF0Z4xAn20Ml7ehSMKORIPpe9iKuvXpdsXG2G+
	mBwGncGAY9U+pgZy25Rlq+IbYLm7ov+pmaN+GyOUQ1gpv2TSd9AysoUvUWQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh43t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f2373e9b4so90083585a.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383895; x=1796988695;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=L6s6Sba+lXvCchbrGhsNLUGuoJnA2Z/viYzn9rjlTsQGVcrRrysA6Xgu8PQQ0K2ZAq
         QFE8M8URUcFYd2Pn5dbvqAXA4G8bAG6fJN/KkoC7Hgpec3PalZEPpyFxO5d3ZkSf0hpK
         6D7nUnobVW2X5k1udizvwHRGKGhF9QulTW3ZeiUTle5IoW8A6une83VgEUumooVG/LMH
         POXnAkKzj3vGwseKt0m2yeWD4R1j+L5oUyY7p4vGpxQ14B0a6RDjFn0WNP1lUxQiyCuy
         BcdiqTGeEG+djYOXTM3bmE3jXBRTkcqDGNKNydWkdsPtlCDFQJfK3rpJ/uUK9s6uvUbW
         Ef3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383895; x=1796988695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=FTpU2l2fzpRK/ofrOh3eKjECUO2pQWiaKWweGXb7xmcFHQ+cfaqv2d8Bz6KHcQRf9R
         2KRY1N6TiI5rE4Tb3+mx/+Np0IO4dEPCH5dggXgHFN/4+adYaf/Rz8Pi9LNAIL1SIeun
         lEf6RjXuWvcnQXbXClQGdFe9ba6AfqvAD2kVK9lOzXehU6CXE7pjXE/3/ARZSi2ykVKi
         BZaM3VN12pi1RTQu2NHisQGnxh6VC2VLtWQjv4Fpda8tB/srnF7LLbiP6jxddAl4W4Wx
         qLdh+RzbqB1Yo48IPzRptBwAgSL25FLKWddoWTVlVLTc/bScik7xC9qZ8A4wUkmp9S13
         0FSA==
X-Forwarded-Encrypted: i=1;
 AL+hErEL1WTaBj+V1MjwUIbUdLmA1UsXMI0EgyqMN4BBAzC0tU1uaCZa9yjZEb7PMAzVvIRPimMj5E/sOQ1P@alsa-project.org
X-Gm-Message-State: APuU4Z+QEMmQQPnURUUT5lL3Hs0qloa51kNHa7fyIUGbHiDrh9KiH+28
	KiF57ptU+VAOXknhC0LvlZY1xOfPXnU9SDOKRNxvWMieB5rMIE3v20GMsz6ouvb9qQv0bBmApFk
	DfPOT+1Ph43/MFvZZUKiD20fMN6LUZnKs3uHmR8QBg55/ftx2ujRDOCd1RNxkgIG8IQ==
X-Gm-Gg: AZFdTZc6AdtN4Fumk6+8hPFHuAOxX4syjeNnECqyLvhy60JJHYpyRBz/7+4IhvO8xCF
	3e+Q/a4xdHDkuomLZ1ie3ENo1SOQEcX7SVAjZTNW/4k6VCNBgRdsMmaeCk0t7ThL9K5Yx7AM41D
	PHIrj0fwGfbVWiihCSAqxhDOaUQt45zbgLpuGVbbMNvdjqHif/kouSqT/dXXhe3mfFz2UXsEWx7
	17S9hEBK35ZeMgRzlKx/yvSZ4+9ZrUUUA41j17HvqBYldQFEcDn05Gw67IhfENhyrU0JfOikmRs
	491MS3qAYBQitrfulBWtkaumNGxZx/lRfzwGcNJKT5o4WGUE5wlAtDpylMIqStwFuKw7NWBOpWp
	WO/KRHY4LQAGXtBRId445Mpr45L2MqZGZdctI3skYCLyWA5/J0AKFgsz4FrXvMUiJ
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id
 af79cd13be357-94a82f1398fmr212510385a.83.1796383894750;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id
 af79cd13be357-94a82f1398fmr212505985a.83.1796383894289;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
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
Subject: [PATCH v5 08/24] ASoC: codecs: wsa884x: register the die temperature
 as a thermal zone
Date: Fri,  4 Dec 2026 11:30:44 +0000
Message-ID: <20261204113101.1141644-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sXveKPdKeo1E-pIaMbFYBtPEIJdTLUuk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyJgVobgsNlWt
 iD+s68TZ/g+tMdmKFVQxavreQGLBnHGBXwhlc0YEWAV/pWQoebV4sZ68PKy8cCGk6J5+NhUDR/J
 DNjkpFHvgzzV9DU82GjyHWgdA4EpK2k=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a497 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=tVp_3sND4Aq6qzMKA7wA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3znQ20a72Ba4
 DnyfZeRcegcSKLN0Dbbg7jVFHbINFjuP7vzy0uWFhqn7VGkd7TcHdHrNTGc1hTvAMFf02JMphww
 Sy7TWzQ/YS0VJmFjEBZOtm0hAdUcfnN3vtzj8iKGnsU9BvUvmVtlK0g+Ng9IDSJrQWfOf+gP0+A
 aSu/lGYt47hEJYZYuetMQUH5Y5rEO5ApwHYqD9nkl6THkZEGBj1/0wDoPMxM1ls8E8ba25mp2sT
 R9W+3hTwEbP/c6js78q62bJUulM8TWN77VbMTsZ4DQUdQg9JvzfVo3CNLTISOsNh1M+ac+BzprT
 EI8vie4wMt8/Fnc7Qf1S79Ppz/BAz49pUa/+Ep17z0kdGuWBqh0gA1mlMeB9FCRflKuovXUMZ5U
 BoRTbt7MiXJ4lowl4N+VYTF46uvGQvO7sOJQA5rA7ljFTih8rWcmTQVUP3qWulwoTi3vHaTlG6d
 OWP8SHGmOZZwuUkSXlg==
X-Proofpoint-GUID: sXveKPdKeo1E-pIaMbFYBtPEIJdTLUuk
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
Message-ID-Hash: QNZXT4T3CIXWP72DPGSSFQXB3UFIFCOO
X-Message-ID-Hash: QNZXT4T3CIXWP72DPGSSFQXB3UFIFCOO
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QNZXT4T3CIXWP72DPGSSFQXB3UFIFCOO/>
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
 sound/soc/codecs/wsa884x.c | 82 ++++++++++++++++++++++++++++++++++----
 1 file changed, 74 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index abf9d88ec7a8..e5813ed139b3 100644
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
@@ -1779,21 +1780,19 @@ static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
 				struct snd_soc_dai *dai)
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
-	unsigned int num_ports = 0;
 
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
 	wsa884x->vi_sconfig.frame_rate = params_rate(params);
 	wsa884x->vi_sconfig.ch_count = 2;
 	wsa884x->vi_sconfig.bps = 1;
 	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
 	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
 
-	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
-		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
-		num_ports = 1;
-	}
-
 	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
-				    &wsa884x->vi_port_config, num_ports,
+				    &wsa884x->vi_port_config, 1,
 				    wsa884x->vi_sruntime);
 }
 
@@ -1934,11 +1933,17 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
+	/* OTP trims read back as zero until the codec is initialised. */
+	if (!wsa884x->hw_init)
+		return -EAGAIN;
+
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
@@ -2060,6 +2065,38 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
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
+static const struct thermal_zone_params wsa884x_tzp = {
+	.no_hwmon = true,
+};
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
@@ -2196,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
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
+							   &wsa884x_tzp);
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

