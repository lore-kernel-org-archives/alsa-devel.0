Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1669A606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=MJDWNVVe;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HJqFKPC3
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 43F2D60692;
	Wed,  2 Dec 2026 11:57:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 43F2D60692
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209072;
	bh=9XCeMdaKgQtBz3kAqViBhmJe4YcpcrMD1vLa3/0RitQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=MJDWNVVemtVAdl16SCouB/s3BaCi+zf/aHhYwO6eOGSe0h9upeBH1/8k9OFt8NrGD
	 /rbGD4Qcgh3TlcYZSdC26NMcSXsibq0nYc+58hplYxgZfysKXAdT18FyztDfVRlEFD
	 31UcmyByLmmKLMxwbGvMMo/ncA6QSRH76jrDoY0c=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AA5F2F89D24; Wed,  2 Dec 2026 11:40:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 041CEF89D3A;
	Wed,  2 Dec 2026 11:40:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7814FF805F0; Tue,  1 Dec 2026 13:48:24 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129302;
	b=LB6sIPBRU7asfGCJJ2NAG73kKtKEinWEVldBVmyTJNVBf6ZWZme85BTn57M6ZWUZdLOb
	 GyZXJ1dQKJZiT/gDnRjj3T6xVQBjw8vjadLNkqI8Z7LIfyBxCG/niS+SyfZBC+tjkKhm0
	 z0TTCxBMF9l79gjd+6RFUtS5J0Y4mm54hilly1lkqNqrdEXguk9GZyGJIfZOCR7HZcuCg
	 oJSN5pMoCsuJM4xgnopwXiDKCWcCPUqvynK+UnuSRivt4eZF2koNoeByBaug8DLDHpAdn
	 vnXcqFtPY0FLnSlV7qX17vdeVnpYR6lW9bQ7H2jgZgnKLT5T78jydSoVt91Hn5hXieg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129302;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=9XCeMdaKgQtBz3kAqViBhmJe4YcpcrMD1vLa3/0RitQ=;
	b=o6DQjlHvjGvSNB+5GWVDaQD/EXwIM4ITc31OFVOYixaq6A5/iDzTbBD71iXqKtZJ6zGN
	 ZUwPw/3fZjqX8B83cgWTzMU9jzU7ebRyZ/lLMbgHQH3QDNe2pJj14/cuq7xUMTbSkOwrC
	 98VC51kp16znI1bcbFH0HZmF9vVm5e0tPAOS1DAUgoSc4E9ZiuoMEl8cQwcQ86ilMo06u
	 6bkbYwh2SDBufWrYUtfLH5YdzeXSCB+tYaOaUURl54QQhj1YwyLuRUsVx32tLaFgD8lqx
	 OGrEwFXSaBPG+SBwYTAvKqQKVhSKidM5jBob594uZDB0TUscdu0fuBkGZ7G7A5DusZg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HJqFKPC3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8E1A7F8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8E1A7F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HJqFKPC3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQHHx827523
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sHkeIm4RalR
	pZ4n87opkytrHR25vWnrE4cHamlKiGxU=; b=AIQb9XkDL3zsxR41GwT5YNvP7fz
	7osopUy4+Qb8x/YVHPoPyvVLHPwFyeTgWxT/mCQzHhrGoKvJAAvEZxm5S3IcP+Sm
	7EU2fGj0Aif9Tflu2GIYMtACWOuB4mPekzc/HymVliEUkzuGeA5OZxHPGzH+Yv8t
	jUGqQ5gWnXmFlhcRaBV0SNu2km0rh8HU3UNhBJI1DubWHel4i0laut2m+ptMUPrK
	0Jr4s9hlF+zXdY8e4h/qoieG7wl6cKKja4MdBwTTcd5ViOguEvDc1/M/5wttzH83
	jGTHhJ+i18QUlEThGWFBYWqo554zpmbi5srG8kcbwTh3DUE0cxtekSi2H1Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2273-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:19 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92106c98714so219604126d6.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129298; x=1796734098;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=HJqFKPC3yuOzf2u6TzlEuVV5pFI7Un5PqlSSlCy/l9kkJ2USnG3ovEJEJ3YnC/z55c
         UF6E54WmVWv5+VxrOtLUMS7BnmonLiJBB3UjIXu6E0PhKCjCfa5Dvk3eP5WuPjObgyRe
         VaalSgT4Cxclx0w+1rXXIc3M4z2WrYqqk2tvQtC9L+24NwmVLXs9x7mYM3ryJ5eUHq0j
         ATIWxfveWBxU2bMv2Ub1GRNkfNYLgnov67kYGbSEu8leYGZUVQ+T110Cp5eKzldE37r2
         OfKkSjD2PRZNvNEAELYqdrS6qe67rH4KGMeh+t+r1TnWa5DGqkRTe2/l8zWGP0Twg7Bx
         pThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129298; x=1796734098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=wKJoSY3oAzmfWuP7prKmX12wbMgDLfq7zwyc1MRNDoRN8+hvxYeQqa7ynwmrkMDxDj
         vzvfNwCb7jqeO7BmoOp1bMPntqDVeCh9YcY6/4Mdz/GVv6ohP2v/8yrLtWZP5DqPoNWs
         QvBSbuk4afouivf30cT0vyVfClJpuPTd47Gb/5FDueO1M943yt79HfuKU6/9KViHqYv2
         SUMhK0LFhzWNMOqLaRFSn9jZl5/mySNMTmDnXzdq7NaN0Ce0ct8mngnVobg8YTyUq9kR
         GALwWbNMNP8mx9SG0Bq+wMgqndMf+U6phN2rKN9WjMBX3WbD9jpnp89uDlP0rFdXOeXg
         CL/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEo/zx2rD150S97MS0HT7zsvoumuPL8whjkcHJSpgMhdS+QAF0kHR1RervGPTbYELQWa2HMKV7V/pdc@alsa-project.org
X-Gm-Message-State: APuU4Z+43dPDWm95Ek/H8AOfz2x9VMX8BKRaZz187qBe5fD4AWlPkMDE
	hGa2jxn1PuMb7s7E7rjyAvyllOL6Bb2OtUX/+JflUtjL69jqbPJR8WsoZkX5EuvT3oTecxiuEu6
	vi+KSJ00+MlpdquKqzyal1sM6mkPcmuXosJHfmkjfqvwvUG98RVuiU87aNJbWriW+0w==
X-Gm-Gg: AZFdTZcQxKxvah29sJv2RHrFtnqsDLCAvR4gD1N81DVNSbI52Kqn/TCxvBu85ZURTZS
	KnB8vfTgP0s82Nnpjv5o+8X80WCSGKrgWMrWZ/+fu2OGf36614ZiEnUlYTvFlW3MHnPv3DdQNhU
	WP8L0Xs+B0g7mLVR44spY4n3KO+Z/BLpDAK+RGfKEz071AWEXWrfvYxCncdZbzvd1VD0BZMIjaU
	n7dGzsuGZRTbLy0pCbPVP5aQOWAeCWhyGksd/qgXzETlzrjzuf1L0PilFwyzodxYoE8lZn5rr6x
	yz609Yt66ghNk0YBzORuNCyYtLtxYzPG5X1CGm+sPNfio9QAiPR86/qOKISqGRYbZu/zZjoQkHJ
	KfdJ1OzMe36fLz0gcTc0NAvq11Zc//v1zB/1JbE4ufaXRw53MC76lgCfd21JHkCpn
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id
 af79cd13be357-949bab1df30mr7453603685a.44.1796129298185;
        Tue, 01 Dec 2026 04:48:18 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id
 af79cd13be357-949bab1df30mr7453596285a.44.1796129297597;
        Tue, 01 Dec 2026 04:48:17 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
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
Subject: [PATCH v4 08/24] ASoC: codecs: wsa884x: register the die temperature
 as a thermal zone
Date: Tue,  1 Dec 2026 12:47:37 +0000
Message-ID: <20261201124753.196748-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXz1CgyfL+/+J5
 oZZufdqhRSRVfpu1lA2qOM8naKIFRGd61qv2CpCsg7D65oApNzWnHKggOXAE+GeWFysaTa1zdur
 3tfVyKAWGW3F1f0T9xx1M0ATb3ppEuoVSb6BX75bu3fSZi45NfNGS+Qi/UBtxO/kAssGycaNJIm
 ZBWq2budh6pSjN/Cco2fA4wTwHl9TXHh65OeTH4vsd8S2f/d6jYuN6OthocdVMxGncY+9MFnBox
 afyj0nzjKUBmdSN/4EKBM/lyWVoSuppN+K4J45oz4QdLYuEHd2MXcBd598KN36q5JFW22G/1a96
 l62PjyYIYQGfMJovzn3mo6+t13yX7F2LcO9iHppFZKHCEzxvntu+SulTqbP3aIeK7ALln0C2it6
 LR9Vixv3lftGMh+ad4rBgX93cxRHmJkD540UT1AvG6bcz8zLL+jWZI21524C6FSXD4cuvOJ1WxB
 CUfXWhn722SKy5yvFbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwpMTq+kP5eLX
 pWL360uJkrguulu5Q8HJpdHkFJcfrtlXFIQCRIetwP229bU3WIqa0O7mPGhts6qpGyBHPGNpfIJ
 TXu6KdjBRS/gLzig0ejm/WgSBl3WRjU=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec213 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: FcxRCkvY4d2nCy1PkRB55B_T2gwNONfQ
X-Proofpoint-GUID: FcxRCkvY4d2nCy1PkRB55B_T2gwNONfQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: JNEQMYBOEHMAXLOVCZZTQTAAVGCWRDIA
X-Message-ID-Hash: JNEQMYBOEHMAXLOVCZZTQTAAVGCWRDIA
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:20 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JNEQMYBOEHMAXLOVCZZTQTAAVGCWRDIA/>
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
 sound/soc/codecs/wsa884x.c | 70 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 91aa004d7137..d0a00aced220 100644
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
@@ -1935,8 +1936,10 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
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
@@ -2058,6 +2061,42 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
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
@@ -2194,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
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
+							   NULL);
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

