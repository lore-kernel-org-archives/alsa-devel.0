Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D67E606A33D
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GLXhp1Lj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MB5eRC2t
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D7307603CD;
	Fri,  4 Dec 2026 20:48:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D7307603CD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413745;
	bh=3T7HtLwUUFCYw7lV03ThY8vy4T8kXiDQOtLgH3lx5K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=GLXhp1LjX7c89EdQX1IZBl4o3BlF1+QQc5UtFTKBVJwWeC4tZliWjPzJQrBI1xjsS
	 Sm1u2CAXklXc0YzcN50UFjIEWrYGXLag6Z/xzjig1M3DkmgMpEHtjt2uGjmipA3crB
	 rPrzN2lpp7bNoDwNhZ1yk5cE0mmvhIjb/mxVKFH4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 31F82F897C2; Fri,  4 Dec 2026 20:43:09 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C2F23F897CE;
	Fri,  4 Dec 2026 20:43:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7CF96F80587; Fri,  4 Dec 2026 12:32:05 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383924;
	b=FPCKTnxVQqT+IoXzcI2lbdojOU+aGfNjSGoK1GRG/iyE+VQRPG1J9/JoJD4ceiSuguhs
	 gmIlymZHK7PCadLQw/of/JUr203GoXEvhtPxtO7CBepdgteCl0PM8sEoLEyHRH4TtPwdF
	 8ByQwECtnmwj0hdUPGxIy6+UsiMYaDdhLeKFF1ceuV4UwBbIRqGQs41pRXs99fREV5O6H
	 ZwAI8v1XeAdRe3Q0ikBtXdNjPKfssFI5gdWllnIk6021gIYenRgQIOkx/ED3/0mT6AwwU
	 8QRZeIc2PxvV+/7RlVPIiKqREMyaCGMcjL8ERe8pB53nqFzGzPtY0sFtxX9lFniRdRQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383924;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=3T7HtLwUUFCYw7lV03ThY8vy4T8kXiDQOtLgH3lx5K4=;
	b=M/hjjL8+iyPkXUs5EhBbQcLElWC5DhnOFnpXrndVnwKprtcM3JdekUpYtARI+n5pStXE
	 XLcpM9xMMCfo/egO3QMZkts0stZKedP06zFBN2zltCTl88gqbWmK5nyAfiolS2ogxGs3A
	 Ga1BHEriijgbe7rNLLN0FmBhDuwnV/bun6NFe3AF3hr8jLAzfWV04DBuYZS+avi4uYUXN
	 X51NRX5HeFbtY743iwp8b4jYiW+MfmTU7P+pSlB/hqqrcluTql2tjJTNnGgbtRJ9jX1OK
	 5OPaHdan9IR0gXN+WvjXLyercQDSaAmjX+EI2/ltWRdq23HvWS7QJohkE9Nahpl+tUQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MB5eRC2t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A6261F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:32:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A6261F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MB5eRC2t
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BI2Ge2756069
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=jKvW9Fif6L7wKG2WCeIz0KEiB+8
	CyMyfur+UNbmBGnqvjRhlozp9F7d1gVxn3UrRG9Tnk9ASilSFKO0k6e1jEqkc07H
	JH61xQp2h8VQSQEmbzjZPwo5M85tA/MoqGgBUrPu9MOvLVWeVlO5H5Go2rc1GNco
	mfjEVJjC85xw54lq3kQQo9NTIDnT4Qntw/GzPR3rkJtaWBHpysK5AFLMwdAcfwq7
	lEr6tkxK+leJ2ECV7Qa+7QFUNozNlnGkSzeRB6LRbd1f/4JBhrLSkTJ8LZsiZcqy
	vk/mK3/Zf1TBQnHr4f7IJ9FvB3dUjep5HyWRwkD67Cxbu3sIG4C4SvreEIA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13e6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-990c957f129so1849426241.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383919; x=1796988719;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=MB5eRC2t+pe/NbEK/0agLMjAqpCC64sL6McccdYH3xwqVLXc7w9b7gb4k8x/0nWuWx
         VdJJ565QnXNO8KC/0lnE5LP9V+UyoUBpvGvs+ulf6SDcnkjeIsMP6aaT5qkfLpj5IV01
         cSotg5CIfHy8H6fqpPjb6AI7v3y6JhlUAAz88TAm1KYSNkwR27eJaCilgqUhORHaSicn
         dHWz7CPCvV2eiv6MshbVTp2bWuZrFf9DvKhjpT1ntYxlON7ZovQPUoUxMVszzzLQ5Crq
         K4uh+aPg5oFc9mYx+iI0u3btYJKpbcfMWBJFrfOBOd7TYTPZOpYKJUaWyzG+PLyPXD1F
         apWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=Cky+rcMjG2Qa7BckaY0nyZ61Q6N2XFLMlI6MekfNoBmDyod5CzBtKWRSRN87+RbMYT
         z5XPH3sknNwHd80DmZt1SHfQquMXoP83z6MRHs9kASn6p3s9p6ih/rv77sdvA6WhMG0+
         cde0t1lOTRqmYXPCXG5ojOS0bi3OH2AVTtFmEnVssKEIJWiHeMLABzFfIU1rdktvbJ14
         yZiqnhh3tk4Rp3XAmUP2Dg7QDLabj87HylUoOmj0PSfn+fzI0PB2VTcBRuiuxuyVnuOV
         BZahbkxT/qzo9bLxsYtCtgCPAGcbM/uIY7bSLeILxwWyiN22IdtzgANkcHiZU3HGabEu
         uvIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEoH9mDB0ovhx/ou9ObP76H6EKsS7ePVbo9acbj095X2vby6SbYxUlw7zZFaZtarbnZGr0kMhkhTnwX@alsa-project.org
X-Gm-Message-State: APuU4Z+9S6LEd6Vsq2BqhSur0S1DhdvnJWNUOe8vxcExsjZ9CEkNgWAy
	8QIBT20NK6UKvFqTm7YuvZlhB5AclTqsUh4fFv5MObdtlQq8Wn3hFMPlwQ0iGctZFJC0TQw5xz0
	OLKlhP8IdCOBZChC0Dlj+Ex0KLJj1qOtpcRMNkgocowxeG5wWgDvS+hCuSS1t3Hk1YA==
X-Gm-Gg: AZFdTZfNaYb8EjMnVDd1aSmhbDM7z6di2rGqJweBGWe33zk59aYeAjmPcfVXSl6LdNG
	WdconB1izJ0wh/pdj363hARpeqpfFkrZ0KAwsd5PJAkYSfpCxlEgF4axRbbsnW4+WfRjhE0u39k
	EFueq8Tkh7jiEBycobLnZEGHpiIDA31MfkMxuXhHDGudnpAG0QCAna887XVQFRv2cJFr/WE/bVb
	SGzitIUwCi7KpJf/sS4jx6h/wf7n9jECTXy7aU5zCnSHEUr82IEsCXJy+yfB4Af6knt28sUMnPr
	oHWwqQDrV2C+mEOPV46hs/jhTpvSoK3hCrqOiGaNQZR9EWeF+ZpXLLIH1Grxa1lRUFnStL6vb2N
	87DpXDmv9xRgKG8GiXy8dxBhr4rxvoZM82BNPUjg3DF3rqHg7SixR5CkkzysoIdZK
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id
 ada2fe7eead31-7dad6a16297mr2704323137.20.1796383918951;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id
 ada2fe7eead31-7dad6a16297mr2704297137.20.1796383918460;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
Date: Fri,  4 Dec 2026 11:31:00 +0000
Message-ID: <20261204113101.1141644-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzhMO1E+MWwvO
 ee5cBc4zzeQrltXUq64ClTIBLxp0iXS0BgEDdkNGv/DwYO829MiwGG0ruK1IJCI68WXRiDqfpYG
 auTlSycHIoo0oYcLQlm2rH0AqRHXlQCOMNMwdeetfmyPEuyGSPTDkFnT8hy5D1NB5K69NHD+p3b
 JI8BaAz2dFWu4Z3Vc4QgFQnEAbnxRvIMftXxy3dGyX7nC32uNKR3jf3af90aDoCakfyQ36mDa5f
 3EfA1L7dBIDQh/wwld2CextgT65CJDqsGrE1UAk9XFzWKPqDv/IRiyRhwcmOa6NeQ8A8iq4Yvyy
 CvlXOO32YLVJiLswF4r7wuxXAmVnYhIBAKEAdJ2bAKfJTkhRemKE9m6vUKq2vFcmK5uNK+FPcKS
 CO8TEt1/YamC+FXNWsNSyyu09EElt9ILSdciMtvOximUn9sTXOSbeQ2G6+D9Yvxfd0jmxI83zyg
 Mn+roTlz9mMY5AVU5Ag==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4af cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: K7-Gn3tW5WFMD2Td-wH-LuUt_lA3Pojv
X-Proofpoint-GUID: K7-Gn3tW5WFMD2Td-wH-LuUt_lA3Pojv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1QjUTA964Asq
 ZX6/CY5ys0Y7FliRLxi4pCD9wU9+5n0X18Z+9oUQdPBSySdJkGYwWqlpMx6BkeyysNP66FykA1I
 IkydmE/atqQKCEkpVrLEuGgaPjfJX60=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GFRBSJOFZAEUV6NPOLRXA4KTKHBHXJHM
X-Message-ID-Hash: GFRBSJOFZAEUV6NPOLRXA4KTKHBHXJHM
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:30 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GFRBSJOFZAEUV6NPOLRXA4KTKHBHXJHM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

