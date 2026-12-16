Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF9F606A333
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=C99/A2y4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEefoTNj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 73A4060302;
	Wed, 16 Dec 2026 18:09:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 73A4060302
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440951;
	bh=2z472p04eZF7CCiLTklSTUcuCykssd2f024gn+eWqLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=C99/A2y4Pqzhi23VLhJKBxhts27YoUzrwCrUCoAjDAG5vYYWEqNW+if2lg7yTkJNl
	 rkCzh7Di3eIYMTd6pZuhnMVPUbay9nf6v1A8Gk+tx2IRNE7RzvefOmQ4q1VKhmEeav
	 s7+fI+xAXzQGZZVha3D0ZOWYd7BEeAqumKMxnyL8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 72E72F897E2; Wed, 16 Dec 2026 18:03:33 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4171BF89817;
	Wed, 16 Dec 2026 18:03:33 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A710EF8055C; Wed, 16 Dec 2026 09:04:07 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408246;
	b=jXnF1TMx1H5zanuZBDir+rZGnHbQrx2fw7xdrAQ/6vzwidLXQLxwbIqZ8y6StX2riRui
	 rhhYkaOU66rBdz3k3Sewdl1J9+FqlaQ8HGq/Y36JfoxmyfWvKdIBOn9S3584eERSh195e
	 L3lSf+h9Ux3Ti84XuD6MzJUX0GpSRwRb+c8gHBe76iny9kh+cm8wyT9N/0q77+xp/lr5J
	 rWXp7uKZOUx33m0IEdHeZ8D1MytVhgRmQjcv9IoxFL7VdiP7ZqeSt3tYt+9Ifi4Fm7X3p
	 alWZBCphX22AqPX9hJqMm1h44//kwf4xQK1SAdnNA11dhqzpe1O9Iql0SgtXtgDRoOg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408246;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=2z472p04eZF7CCiLTklSTUcuCykssd2f024gn+eWqLI=;
	b=I/u4cdtxtMwQhSZG6ZMNxWrbPGWH2HqS5t0EaHuRBlb9+2pBnouRlibbiwtJqtsD4Mj1
	 sgTb3oZUrp2/xGDeiakFiqslGFQjj3XdEcxxGF2Sr3xqqCu2a+WbW9/Cnglrhegx2kTXn
	 lAGeBLa7KiC2nQTxXOseJX1+8iAugY5uLrQhp/8pBac97s4knjuxq1sjJ5CExPClTRGPn
	 9/Q3GUy/5ZBMyOOL2q7AZlxSMHqBKC7t5YQ69oRnCNSm5WNtHUemkDvkQg8EdHLmBWKI+
	 57g9bWG6eSGLIFG4awY01pcfdQWzsGPxiYEzYQyKHjxuNPrn5v7kmh3pz0TtK8leP2w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CEefoTNj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5E87DF8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5E87DF8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CEefoTNj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG4dZCN3323452
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gOMBzyzE98D
	hTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=; b=XPzwpB7o5scWuM30nFd8f2Y+RJt
	9XX9u9DeUCQHGlWEQL8vsDjFf8+kI2QTbsTZnMKWzm1s07vaQYexcBRNjeaP9Jx2
	HW/dnwSdahfebuL1ubYserVn7sfK2VN+xp4MuFxrYm8+5Tgw+Vl1GaJlfWehZ1/E
	aoqLxszRBZ4kAhj0E05THiNfvmz+8Ru4Sx6+Hxa8tkjQ4OW/BL2/3ZcoGB4gcgRY
	a78qUqgzRGj0fx1/FiVw/XxpEnxhQHLv0JrYJjbtvFTNP3pwYV9sPrxnGCRdVQ4B
	RXHu4rcbBIJ9LUGcWiOZmmmZfORa2EnFqF8ZyHlEjzJTVLBfrQ7aNym1q9A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:03 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7db3623d63cso278701137.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408243; x=1798013043;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
        b=CEefoTNj9JYQEruZIGGIO8z5xcR+AUCG/gcXhnaq3gaK1qfqoq7xIZJZfOP9TfqoAZ
         lmJ/8V0Dukt0p0CrGpNX5XwBu9pzGvmShl1ikP2mJB7onNwHnURCG9eynTdF+kKXQBSs
         zuFpKX+kQqVkgLRwEx3cZPGzhRpbij70KgOgOb1Pvn3z9Vwp1gqfRelN9FlhAZt3Q46b
         Xq4uMyjfoy2iw0CTz840QkNgMl1sR+IGWdbm3V+yF2ni7He4FrcWBNxurjzz5hCYqcYV
         KjxrQl61xOUyOM1SigPHp0ydVl0g92mBh5ty9JgRMT/74wg5veJKiWFAaFcT/LUBKc1i
         vXuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408243; x=1798013043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
        b=Re1ZNagbToLJR+2ddtYBNJmAYiSq7cV46daDNTFP2fbaJCHh2q2zB+zD0X2uXA4cDN
         dDrskNFPAGH8p9K2Xurz8h1r2UAGlAVoE0zK2lYrGU1kHvj1T5DBVR0uDMWVsxN95Wc+
         uZS1sPKSbfNcb+IKbSitDo8WFWS4G5WHUQaNF5zjZogI6oxlOtBhYgtAITha9KEft6XX
         ZZgCPmlNvyFZf80Rr8sKKw9UZywqRuDqf2J8Iq41JzezLd3DKaD5lFsV+DJhi0LpsL3d
         wKWidf2043bErRQt215Ge2mttLCt80d7U5J4KMCBRbuggVlFDEItztNpcmN0Z5KZmWGf
         5v2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG7bI9eMhNLis/d+HX/zQqQ2rz4o7fyh44tLDnhP/CtsxjDDNEv7Bt0YuhlLibqawYvlaHtvhXHgVZu@alsa-project.org
X-Gm-Message-State: AB4q+uGZKSqlRch3oYDuaE3jUv3RSafgUOm7y7Shq7+aYlkg8yqMT5ro
	gSC4RTPivCjNbx+pSVgQ3bzxVo7B2uRViJooAtQ4X9X6Tqph9Bbf1ZSgOLqszmF1ysEvKg+dyeD
	tHZIcEdsEhY7sMFn1VY24fOgj4VTxFdoizUKar4GXQe6XUA/JbHC8D68Y0/kkIf9XyQ==
X-Gm-Gg: AZFdTZcfwXyy7ABvjtTfr1b6y2ecjrAfF46iSyyZ8vQdlK5EhsO0jEbg3fYPbnaISun
	OpsXPEoUFuqbK7wxJy7Uo+pvaBg0+tN8ghxkpZNf5JKM0Sr4cj/UITMpQkFVDkqiTqixlfa64gI
	I0uf2aWvUrrSZkWIv+I7gAB+J1bmVcArbSvK0Y3vrX3GdgDHQPirX6LDGYo+ZzFWM6zv3WjPc6v
	QCJdkkhPdaOg/LfjzAIdE3QnfhrGC0FdckeZs+GujOB2pwLRgXINg4C/hnFx6QurkarjshZHbGM
	1l5Bpy9AnMlFqh/OtCO/aceKIArC6MTY9az7eQs6ocG0XscD9+QnYwiPCdcynu+DMN5w268iptY
	1u4WmB44saMrfhA6OG5OcdZJvbyiBtzDgxAKGA9IZ0qiqhqkha1rsZmvse9g1+UnGZbyNrzFT6O
	w=
X-Received: by 2002:a67:e257:0:b0:7cc:9d82:ae17 with SMTP id
 ada2fe7eead31-7dbd02f2e99mr719517137.11.1797408243057;
        Wed, 16 Dec 2026 00:04:03 -0800 (PST)
X-Received: by 2002:a67:e257:0:b0:7cc:9d82:ae17 with SMTP id
 ada2fe7eead31-7dbd02f2e99mr719499137.11.1797408242591;
        Wed, 16 Dec 2026 00:04:02 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 13/25] ASoC: qcom: audioreach: cache VI calibration results
 per speaker
Date: Wed, 16 Dec 2026 08:03:11 +0000
Message-ID: <20261216080323.19893-14-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245f3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: yzV2Ezw-ket34CfJrwiNH3Js7I2VyrPF
X-Proofpoint-GUID: yzV2Ezw-ket34CfJrwiNH3Js7I2VyrPF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXx9roYVfjXlsj
 BwErBCdmigtDwVZViOsrqCOm/5s3zZ6eO8oaosAXPEZ0sPOjZAHyQd8GiiFTlLBz3zLHj8/AtMu
 y3uJPVNJCx3nIPgDxfcroYbxxfoIm4U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXy3/EM8pkPTOg
 TXCpC7hNMxdHEz2S2tHjkqWsOmJsFQRQDIR79Z6ZVQobJCquY4g3yR3uG8qo4DPjZX5+ct4RCDs
 QjiIQQji5uS28SYJ/Mz21sGyZBBkFk4Jo0EH++INbaav03fQUTVgousJtGWROE3n+WjC2yuA5v2
 ZY6PBW/gPwjfhPKlbkq/TUzA24Y+rrSqecW3vYtaMQtMyNMvRz7Q4FdnVGWrFqpaJ+zC7VD6r4x
 X1uqZH/gDtoaxRxabcX/79GXTPfhsE3fscN6XOGEH1WkekPs27MzEb/k5jd2GWEnV4UyoLZaIHe
 ETD7w4BAGpoLfKs1hGAi5WNldiHf2+vymVokTh/lfXb0Zb1AbJ4qRWT7vqXsNL8Ggdkl53ckw7V
 pH+V4iXkofD6AkwTBWEFuWFhIEy5dvfbdqjTm0ZODmNMMxwwMCueSgmG/ez35bbsBo/eAxqGW3I
 yV3fhb6JR7X8NIGh7Qg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: S7ZVQ7IQRWRDHF2YYQZZNLDEOVLTFCOF
X-Message-ID-Hash: S7ZVQ7IQRWRDHF2YYQZZNLDEOVLTFCOF
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:29 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/S7ZVQ7IQRWRDHF2YYQZZNLDEOVLTFCOF/>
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
 sound/soc/qcom/qdsp6/audioreach.c | 140 +++++++++++++++++++++++++++++-
 1 file changed, 136 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b7a5b1625e66..c132610a8391 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,27 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	u32 last_state[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1444,16 +1466,116 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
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
+	/* A zero-channel event has no per-speaker payload to advance the run */
+	if (!num_ch)
+		return;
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
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
+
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
@@ -1493,6 +1615,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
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
@@ -1520,6 +1650,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

