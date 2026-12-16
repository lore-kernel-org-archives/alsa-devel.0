Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC92E606A322
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QbpRJ5dX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjG74b+1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iqv0u8nz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2ACB76018B;
	Wed, 16 Dec 2026 18:08:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2ACB76018B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440919;
	bh=ZCrbz+VthNzJQFwurAyQKcEJGunkwFCzedWfKk1iHew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QbpRJ5dXRxoYWxCM/K3W9yV6PhsPxewqQh/BpPqJYzpVmGkX+soSX+SJW6b0zIkfR
	 IVSTGwM/EuKXo/esDiZ5FlNtIgzIJ07jrpGTzqA7m8B2Y2pcGIZI3ebWAwFaadVR2u
	 UpVJ3Qzy0OphM6c/2UbZ9gKQ13VIOXhz+nvrwPjU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 01759F806B6; Wed, 16 Dec 2026 18:03:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 0410AF808CA;
	Wed, 16 Dec 2026 18:03:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E1B43F8058C; Wed, 16 Dec 2026 09:04:06 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408242;
	b=FXipYZwDExb1Bep4dq+OJWO22v4+iGSlKybn1LQ2253a7o4pfzP5oupTkGXZkUJYPNFH
	 GRIF05cnOzHSvYYPxnB0qC1d9u07e4vwRVBV5hTrRLg0b1QeREe5+WQ8g6X4blo7FczA+
	 qpBS8h7f4Mr9m65NHfz4AgX0hrGVFHX7+g2ffnQVHkIjPqLXlriLOmdrTkuIkHCXtNNS7
	 PdxSQce84RfGZ+rjpg9OaTdamE/vywZ6rWcWZJUf6DfsCJpgGThg9UXdoEAcTB1+LT3V4
	 dwq7GHEe971ccE4Xe3EvsFy6Kt687WSJU1zalwBeFtw+KusdjIjlkLrmQ/Th/rPo0tg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408242;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=ZCrbz+VthNzJQFwurAyQKcEJGunkwFCzedWfKk1iHew=;
	b=B8NuqwfQt+2AAousHReaqLxu67W4Q8mit1FUarwZPQZeCI+vuz7eLtRLcDImEELD9ZSF
	 jgVsdA4q5tR/tXulFrEJgAqOt0XE13RJSKdWZ810IksRDpEi/5aemtfLXSxQ0x2IDGcXO
	 Gdr94jiwiGZg2G9qStkRLhKfCn8pmeW4jUS4bpwJzG4KczUta7vUoQOL9n6LVDV1ORc6C
	 ocDkxLF7SlkoRkFZ+mN/05i6HbwiImmLZSyRop1cA3FOW9O5A/tZJg+MgPe7rO8eLHFpL
	 vRMamkJg+VzKwmQ6rCMxYnaRA15AoCGkyaRmErZukixvDr5lhnvKqHsAKvKrHNIbvKA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HjG74b+1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Iqv0u8nz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1B02AF805C9
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1B02AF805C9
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HjG74b+1;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Iqv0u8nz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7schY2095458
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E6lJfnDvpH8
	f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=; b=HjG74b+1DtJmyro8yKUSE8JE8pj
	/wHUIEixfK7DUwIREmAx3WCj66K6kC/d90t+3Or+JbZC0zlDLf56o3+klPqaNcjo
	Ww72S9Bkv3gk4F0z1RW9vKNq1p8lvZCp89UUe4+2/2eyTbnGhl/XbRVcHHD8UN0t
	I7jmlxsLqfZ/d7fQgMwqN18s3LesD9su2UOiQ9Ojb4bTd8pT9uA295oKY5trnCCB
	ix4aqlnIkcU1tADa2zlkUH4Z9rrafqMIwxrmjeTolbBmXigGQTC21Y+Ya6GKpXea
	goaQzUmsmh9nbUiJT+Vss+cAm5GHvk3dRoV9Y04kLn2F3EoVcFsYpSab11A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:58 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db11133c3aso1399107137.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408237; x=1798013037;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E6lJfnDvpH8f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=;
        b=Iqv0u8nziwRYEhmhySutswpUi1ABOKgovv44IxYQPZT5dG0pDZFqQ8TVhKLoCXgLod
         f+TY+CspfhCuNtxWJNzRXENtIz/TlZbELyXA2fboqPeXQgSJN6D+NtRT4VUhYqIH/cQ0
         BV57G+zuwav8TnJYBmja4cXZtyyM/Qj32bXw4LwSb8XnghMesoztV4tYKQnDX7rpmaj5
         WbeS47uWAuz4WGz+Wr8UNQOLLOU8O2Ye1TF5AWzOQdVEMMJV+3vDVn+TyfI7kyKH0+Lj
         kqi4xkAZnEhYdlrHNpDsjQH3fGW12IMDo7i52CL13qFxdDddcoJmscH8UYuRb29IdWUv
         0sig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408237; x=1798013037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E6lJfnDvpH8f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=;
        b=iaQbRZ1bh9xE8ULvIDMFrHFqG3sMWvvspfPuV+3d/rzQTTCmEioVWAlHTEGX3cS4Hl
         YsELmn+MZmHigDgkizNV4lATzS55Qah91emqYsQa8zCkdD7gtC/I2P1QwsIaRv4KBTZy
         Vkrh7rPrOEaxAgtta6Bd99AznDt3hbHyTpE8jxxTQc1SZTjy0wZH0yDhZ5sageowLrBd
         hkqmMN7qhoiWxrt3xjNHIJSW1q4BOnJCsFwAQouClhc8bG6z0C7GHOaWsrG/Tq9QAYVb
         KDtj3v+mQlWSe+ZyEMWxhYSVw3e+VCyx8nkDWOaWip07XOGtjfJz9/Wv238iFZLVPrhN
         ypPg==
X-Forwarded-Encrypted: i=1;
 AL+hErEedXvxg67mBoJACxbF0hfRBEJ5la1pItTt5/J5QHgp7lBtxshWTgb7Qker8CytomD2P1dg9yDOD7ki@alsa-project.org
X-Gm-Message-State: AB4q+uGjWPq38jLN4cDeyjuxjfLaDpKRxxEsWiv85fOa6uCJBKsTEs8c
	wd5Wz3XEzy1g5wALg7Mfe2uk9AajYSFTp/i3C1tPckvvgMb//e0LVq7P+2+3lIymFuMb/9DMlsB
	19UvU60N5rahQJVi/MWISDQAREQKYr8mAiUpTiIslCrBInxhdwLs8GSBQPCDv4FDF/A==
X-Gm-Gg: AZFdTZfkyQO2OU9echgRO+MMFPD7jzjNt3rbmxwM43cyTQTghuzYjKPQ+MwIg/rDfIC
	kg/OewAHgCmwHoL4PcNjb1SkWtfIZQ4ocxTB+WvxSl5tcqGEPdp4z0dETFUXR8ue/pMf6WWDRCN
	aBGDbdOhjvCRnyhshHHUq4pD+5w+KXDqQwrhNKupFCev0LICYz0daHfQ+Yn9+NVYmERbFEdcwWy
	fiXWeUM7lxWc8w33qBYt4PLFxmy2jVvPfVN878LvM+hsrvkIayvt7/FmYDxM58SkT36o7ynUzzg
	N4LjprbWmXUlMYGZVrBIXi4CTEcyiV+7kSA7tNy/5Q4QxGCNyJMD7JuEYn9TR3BaQKQcLe1siob
	oQLHY/QMYe5EKUmp6oYVeSSWoY8FEW6qExyX91xQSCB3qM3gP8SLNo9creakuxnCq9iEQ653BE1
	o=
X-Received: by 2002:a67:e7c8:0:b0:7c3:fcb:180c with SMTP id
 ada2fe7eead31-7dbd021f8dbmr995869137.20.1797408237142;
        Wed, 16 Dec 2026 00:03:57 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7c3:fcb:180c with SMTP id
 ada2fe7eead31-7dbd021f8dbmr995860137.20.1797408236728;
        Wed, 16 Dec 2026 00:03:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:56 -0800 (PST)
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
Subject: [PATCH v6 09/25] ASoC: codecs: wsa884x: register the die temperature
 as a thermal zone
Date: Wed, 16 Dec 2026 08:03:07 +0000
Message-ID: <20261216080323.19893-10-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXy1lfkz6REkvU
 Z4Tjp31zSi7UnO+gC7gqKunKPzjAM2emfhXffQMBd/j5XP3dKZtoFFL6y4X5jfIDu5p8hKGvAsY
 j693JocMKHXNc6pxtuQsemHd9hOppbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3aNdjT5+Vx/q
 up/d5u3IbieyAs+maH1gMs0VneLtpmOflYb+FbE7NS9zLFp02B0tAjaSQVKmphWxlc6uSmY/TsL
 wwEPbfcrIZPQsfY1bbCyr/tasW6c+BZR7eplQy3QORJ88MnEbE15epkeB1e+JimmzB6IhpQUnNz
 SbA5P+nI5P/ImwTtpXsQLNiVHQGgcxHVF0UaiGiqYA0O7ohcbPGGQK5FlKxUbWRXocAMQ51l7k9
 moClCidRh4Drj+s2tTB4jyhyta7ZAFrhntvJgZQAm6jPWpI8A7wmkCW9q1TMlsUxz+VgIZWUthY
 2YFZEAox2lelFInMjBzchzNs6dALsE/ZJ8Vs2IAXSY1eoyEKOXAh2hMRCylBoBqsy4Mjj9jtkxZ
 7uUa8KwVwds/41tMlBVu3VzzhmNxdLOQ1nNaGUD+45gAvyPncjwzMChLcTlT2ZiQkCDQqLrfest
 YRMQtK6IYpfR+0uiXFA==
X-Proofpoint-ORIG-GUID: hi3YH87cYEkrJXQa7CPaubsyD6GWzu-y
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2245ee cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: hi3YH87cYEkrJXQa7CPaubsyD6GWzu-y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QVAQPM4TVS4BHBOUPXKGGPLLZG3ULYWO
X-Message-ID-Hash: QVAQPM4TVS4BHBOUPXKGGPLLZG3ULYWO
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:28 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QVAQPM4TVS4BHBOUPXKGGPLLZG3ULYWO/>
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
 sound/soc/codecs/wsa884x.c | 73 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 72 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 0409e7c5357f..c69d9f992200 100644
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
@@ -2194,6 +2233,38 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		static const struct thermal_zone_params tzp = {
+			.no_hwmon = true,
+		};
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
+							   &tzp);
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

