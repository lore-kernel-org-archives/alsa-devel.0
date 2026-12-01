Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFA3606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ebMx8cQW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W5KJhHdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aZ4jeEPb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5E2CE60223;
	Wed,  2 Dec 2026 11:59:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5E2CE60223
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209175;
	bh=ERL9386R/dgeB7hQhyHMFIJfVC1MtFP5zjCNyvHJ/Aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ebMx8cQWNjnEhSWDFd+twV8Lind/5XmyMLFHU7aN6joViVuyeGNiz6ZRPkYxduh/e
	 3gG0ChEqNyWmW/tsW87eHTUccOJ0uGu7s9NGqA30921o0DZ6hSZf9zQuZlM36t2eN6
	 VUeE/p+6CxGb22xrEwIz71Xfb+QqQDSTcUuYCKE0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 13AECF8075B; Wed,  2 Dec 2026 11:40:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 62613F89DE2;
	Wed,  2 Dec 2026 11:40:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BE4ABF805EF; Tue,  1 Dec 2026 13:48:46 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129309;
	b=eQL5yQNnC94mJUu+mKwESeiwJjz+pqf1/MdE5hZLN3boIzP4AxttL8mjvb5Efub64dPH
	 pN0+SApXpdPKEIoj/ZVkC0rBSzXdUMpP7BJKos08y0D6xkwxBY3GiEV6myJwVMOZjcVzp
	 5NhgsdoX3bHpVudQ1jQq4tgFn6G1aT/4s3fANpuEDRSMgvKbj0K2+MEBk1KaHpTFHM3t9
	 7VmBVJeE62NHs7q2LeCL7N8hsUpC5iDJ/cEOdqQe/1shbFSUT+KM8SuVH0DIXOtrU4pGX
	 cb2qZ+U6bEnyxqsv+OTH79zbQdjkIQ/R3CaaR0nXwYZ5P5wy/fq1LSAInc4mLugI4cQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129309;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=ERL9386R/dgeB7hQhyHMFIJfVC1MtFP5zjCNyvHJ/Aw=;
	b=R/7O1ZFxQRdbKF0G/6ZhUJ3tkCZJGvHllQULvGzw+bmjYpUplzvGLiiDsGYlVBTEnE3c
	 tO62E4XSCPT5Ud+bfEmWU6tHZScpqzR3CkSBxzcoXQIny3lhyY7n5D1hDRPh1A8Ks5G7g
	 5r5ygwIg/aRVm7aIWEcRY1P8H73f90//VS653i6vEV3YbM7sOUU5dmCu5bef4X6T3xB1y
	 +/U2Uz6WpizEyc9Yp2Psd/eKPxL9szcU1Dz6LFyrkjJt9h/cughXtLwkZlwCX47KLoTzi
	 RA5UtwY+urwhKscDECd6u6XRmS5Wfgh+eka00X1EKHyJ6H2lSzy9DuYMv9IZMU59GGQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=W5KJhHdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=aZ4jeEPb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8D2C7F805ED
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8D2C7F805ED
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=W5KJhHdI;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=aZ4jeEPb
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQbDt1379159
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KETH4fO3OCk
	DGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=; b=W5KJhHdILSmqss85J1Q6SYK6Yr6
	R83DpfzIvfMOUt8PKECfhzlcHopvpK/FwJpk7KGu8QA9pQmrbLnf3mQv0EQXRa2s
	oyBJaqFJ9vTB6S4rhGow85AIot4r5CHBleEL7YEmlM19MOqU6o0crSOJjeQyJosw
	ATZFXvvo/jjdmLVopbAvyT8X968j3dX+zi8zvhvkxwYSw1SWx6eO9ug5St1t+b1U
	oUe+WNuCbx4gMyN933/aS2KwszohtQEDO2Vy6o0uL5unK6lNukTroeCWjF+RlGbT
	88C7oOTz0Ta9wHZ55zcHwJEVJSdWNUcB1RxFt1Fc8Jdb7XQyD+AGFLO6N2w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbkc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so2546777885a.1
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129304; x=1796734104;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KETH4fO3OCkDGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=;
        b=aZ4jeEPbBjuaPC3frLrPtbWCUdJcYZEFaMBMB+8Vhwnw8qyPnsNc90ailO+Vo9v467
         HJ2cuFLbwJl2oMEzG7w721zIjQ0tWtYAQeLKnFhMJ3lGv7+SACImN368nVcCiKi41IgF
         pNjqOg2JLCQlyDr2Z6G3kIUIZcjq0lwjH3Ox1LgSHUY1gqRUecCAIUSXghaX8u1BGcsU
         Q+2vqKTxTBXw9LUtKk1Eiy4+LV5skbKFBRloRkxNqe+dNXf3hfZusmuwBH7m/ZLYHE8+
         vZRQ7BrC3y7F9UBSP7a2CK9pDbVM6jJBjQpF70jNPE3I5ptkp+7PS6XWR1YNFkrmvQKV
         Z/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129304; x=1796734104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KETH4fO3OCkDGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=;
        b=SHUHg+iWWP0dr4UxyvZqFe/JgJMtn6j0fumJ0bdBoFbn+oFTSVYcy0TNMO2qe6+4Ge
         j8gdlku4k/sX/YfXtODmYm4p/uZqvATK3rduV+nXsfCAfxYb+4ZZuCXkE+yz2rtrcRLh
         WlNjxK9sER9uGfhYrA/tFmRMJOsEVULUeEGyEsRw7yB+DRY+8ZLwEkVlWVKMqEKUM5f8
         GHkBbF2v+Ri9LUejW4ZbuKm14OAqifh9xyLeAfNWgbwNlrSAOVg6mFInFPNQFgBbK/wQ
         oIKEcKJ61JQuSASHgQWd7aeeIwHfXRQaWhGr3Pf/QTLDEPgTWNO3faWTeXph/IVx/48n
         p2lw==
X-Forwarded-Encrypted: i=1;
 AL+hErGgGpJTk14LVC45pciBE9j6h7HJ7v8IK0sKSlhBm0n7TEdmnGKtyZVMb+PM/WB9fvI49eF+4OTMApLQ@alsa-project.org
X-Gm-Message-State: APuU4Z/jbP9dzou6Eil3Fafw0ZzdgrRgOM3EkFw1/ElE6cx7Ek6tZJAk
	EM+qcpD2ph2Yx0hGiJA6fajs848sA9/AyhhRgAqSSt50NINmosnuH0g8x7VPwzNK5ybOULvJqx+
	soLsrgA29takN/m2LARJ32hPJ6GFdliBQZAsHCveVzBRV0Pm9rLFW0Z6OjMEpCXQq1g==
X-Gm-Gg: AZFdTZf6Can9gDJ5RwRFu+AnRU8BKSXQ1dhK9jCzO9IU7imMC7W/7kpfGjB45HpDdn+
	SCmEa+6S7R4JvYLfAp6FnXgvcmuovYD+k6zKG6PtSOZ8ChOsKt8g/q4vJ81JcByTqH8VUHcypOG
	zW7gPSE5M0gem6yMTeE9d6AaS3ZFQ/2a5X8KaRqe277IoP8RaTd6I56ZAr/iOUzQoWzjH6KiF/M
	yxoRYu4V8jYcw7wwKmgHXnFygUXQK9vUzlCALbwyxuEUhhUlkh8XSSJxMSvC1rTottsLgm+X88H
	LLRt8JGO9uUQVoFnIwarYNF3MkNwYAXqbldNfuZ+aLQso1xtxlujTp0362/8Lge4FZCXiX4lc2L
	6SKe5OavVPyBLPa8OxjcD9iS9E9qtqFc4CoCw5zoBGYic2T4q4LgWIteoFjRe14kL
X-Received: by 2002:a05:620a:4408:b0:949:9cf0:bae5 with SMTP id
 af79cd13be357-949bab3d2f2mr6841780485a.69.1796129304382;
        Tue, 01 Dec 2026 04:48:24 -0800 (PST)
X-Received: by 2002:a05:620a:4408:b0:949:9cf0:bae5 with SMTP id
 af79cd13be357-949bab3d2f2mr6841773685a.69.1796129303816;
        Tue, 01 Dec 2026 04:48:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:23 -0800 (PST)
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
Subject: [PATCH v4 12/24] ASoC: qcom: audioreach: cache VI calibration results
 per speaker
Date: Tue,  1 Dec 2026 12:47:41 +0000
Message-ID: <20261201124753.196748-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec219 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX14o8qk7L72aR
 /begPNge7dIA/FSVClGPVkJbeGSlUDfHi6s3yN47Cc57QZ9KGHMSxAFvT1QfV1HketvrOnCQDex
 7+SPUvQ/rrIvVsu8N3LPUnKGjPG87xI=
X-Proofpoint-GUID: BkHzXqneBFqiXpMmlgxq-Z09wLY91m_V
X-Proofpoint-ORIG-GUID: BkHzXqneBFqiXpMmlgxq-Z09wLY91m_V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXyWV8VlWkKRjg
 HkgVNJp+R+qGtdmo89FzXvRT8yTRierF6/CphvEXj2/dAN0N6iuzx1pOfeUC7eOrOI0UvnKI1P+
 yVhjVcTW+gZl8W5x7TV6eWpPWPSb1EhnXrjugioweEpSMOF3u6HV9b+OhBoA2s4EQzl5h01NvPY
 IGXCMY5zdZrpGem2xdKDh9ASonptNMc80nedTU8NwlRphp+f1jAzxeflmhRJy35AYuYFeJDk91x
 muvS3d3C+zGOiX5NK5Q09/2RbQLdoVkgG58BxbMyy45zEvOAKqe9to6dBQkkExJhloYyoFe0Y5/
 8ZAdUexHedOCQ87NmL5bliFibY7ke41Y4tv14A7t2ssz0fduZDvfXi7Ou9F5tTEi/f4QYGKG9fb
 P7GkJ5k5G/URMIoRG+MveFtrv94/qILQ3HMAi4klH7qnaLb/4FIw/VahhlwZJL6qQ5mCoyIVFiT
 Fqmd7z+GUGszR7s3SJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: R3JNZLWTYZETCGPIOQESL4PKVHTDKI6H
X-Message-ID-Hash: R3JNZLWTYZETCGPIOQESL4PKVHTDKI6H
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/R3JNZLWTYZETCGPIOQESL4PKVHTDKI6H/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI module reports EVENT_ID_VI_PER_SPKR_CALIBRATION every frame for
the whole run, which lets the earlier simple handler flood the log and
drop the measured resistance.

Keep a per-speaker cache (R0 and seen-states bitmap) protected by a
mutex, log each state once per speaker, and record the measured R0
once every speaker has reached a terminal state. Log R0 for a
successful speaker at info level and for a failed one as out of range.

The cache carries an explicit "armed" flag that is set at the start
of each configure of the VI module. The first event of a run clears
the previous result, so a graph prepared and stopped before the DSP
reports -- for example a sound server probing the PCM after a
calibration -- does not wipe a successful result. Turn the
pre-existing state names into an sp_vi_cali_state_name() helper and
add a Q24 formatter for the log output.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 134 +++++++++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index aea482270c26..c48ba63448db 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,25 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1436,16 +1456,112 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool sp_vi_cali_state_is_failure(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_FAILED ||
+	       state == VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT;
+}
+
+static bool sp_vi_cali_state_is_terminal(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_SUCCESS ||
+	       sp_vi_cali_state_is_failure(state);
+}
+
+#define SP_VI_CALI_UNKNOWN_STATE_BIT	(VI_CALIBRATION_STATE_LOW_VI + 1)
+
+static const char *sp_vi_cali_state_name(u32 state)
+{
+	static const char * const names[] = {
+		[VI_CALIBRATION_STATE_INCORRECT_OP_MODE] = "not in calibration mode",
+		[VI_CALIBRATION_STATE_INACTIVE]		= "inactive",
+		[VI_CALIBRATION_STATE_WARMUP]		= "warming up",
+		[VI_CALIBRATION_STATE_INPROGRESS]	= "in progress",
+		[VI_CALIBRATION_STATE_SUCCESS]		= "success",
+		[VI_CALIBRATION_STATE_FAILED]		= "failed, R0/T0 out of range",
+		[VI_CALIBRATION_STATE_WAIT_FOR_VI]	= "waiting for V/I",
+		[VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT] = "failed, timed out waiting for V/I",
+		[VI_CALIBRATION_STATE_LOW_VI]		= "V/I level too low",
+	};
+
+	if (state >= ARRAY_SIZE(names) || !names[state])
+		return "unknown";
+
+	return names[state];
+}
+
+static int sp_vi_q24_to_int_frac(s32 val, int *frac)
+{
+	*frac = (int)(((s64)(val & 0xffffff) * 1000) >> 24);
+
+	return val >> 24;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	bool decisive = true;
+	bool success = true;
 	unsigned int i;
+	u32 bit;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+		if (sp_vi_cali_state_is_failure(state))
+			success = false;
+		else if (!sp_vi_cali_state_is_terminal(state))
+			decisive = false;
+
+		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+		if (!(sp_vi_r0.seen_states[i] & bit)) {
+			sp_vi_r0.seen_states[i] |= bit;
+			dev_info(dev, "VI calibration channel %u: %s\n",
+				 i, sp_vi_cali_state_name(state));
+		}
+	}
+
+	if (!decisive)
+		return;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+	sp_vi_r0.num_ch = num_ch;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+						       &r0_frac);
+			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+				 i, r0_int, r0_frac);
+			continue;
+		}
+		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+			continue;
+
+		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+
+		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+	}
+
+	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
@@ -1485,6 +1601,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
 	return rc;
 }
 
+static void audioreach_arm_vi_calibration(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+
+	sp_vi_r0.armed = true;
+	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1512,6 +1636,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

