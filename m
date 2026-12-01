Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6E2606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mBGlgxUP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4BDtMl/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 097F460620;
	Wed,  2 Dec 2026 11:55:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 097F460620
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208944;
	bh=T1prmQjZ++4RTUGwDStXOr0ro8h+1IvIesqplIWBtcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mBGlgxUP7MqqBXlHZahBhvZcxgxjGNg/wt2gxLo1A5SOzUxwR/x4XQSePQ+gK800V
	 t5bkIv4ZFyaElKkhOZXculmc+uHF2r/03bIO150hcriD3c+fJUnxo0ohoGCJjjRZbX
	 yhusLDpusJig2aHlTkqZYRrxQxW3ZpBaCsZ5AvF4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5AE10F89C8B; Wed,  2 Dec 2026 11:39:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AAE00F89C8F;
	Wed,  2 Dec 2026 11:39:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 294D0F804E5; Tue,  1 Dec 2026 13:48:17 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129292;
	b=fyNXKihw35NNeU9ShTphH6g3rPltXACLIxPcOOS3uDSYQq4JZAtCIcdBOUeYDIRrISvZ
	 oDmTdywFYbiikHi7Q4IZQtEfbrI492s+7MKb9gJJm64Vxbs/r2ZpWe3zqK7CQiPTbczZY
	 s0toEptpg49AqBtQqIMuWV6j0AqEN7ray4LnrYh5XOmDJ5G0RP3hqRd8xNwvh+VIWqxJ/
	 iJijrDCN0QW7Zs9P2rJ+CsdcFEGMcKZA0sn+z1th27IBxCF+WhXFVyNBQdNwQRZt1sUCw
	 W5Qn1lHAMrRnSmP/qQNRBy85Ro79/9Jol50YQRsj1hh6EVitVSKKtXh5RKA+GwW87Bw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129292;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=T1prmQjZ++4RTUGwDStXOr0ro8h+1IvIesqplIWBtcM=;
	b=JkEUMyph3Qi3T9JL0INF8lzS0DJ76frEuFsXeLtoX+/fIZhhtkKxes8xkUJiw7P6UHXO
	 jV4E8eGqK9KQ0mOyOP8OD08Mt+WUyM2/Be82Fj6LUzrRi//3K1m9nvZbHG9t739BPkxHO
	 dIv6xXHSM7n0GYNFJmR2dCoNMQS1MFOLVOpz4HZSWMfcSDxRQLDBwDJ8vrv0a/1zE6Z9J
	 GhC7IzDye8NhdjA6AGYKelFjIufFTHX+R1sw03Semrqm7fRVD/9kPrOhalwClE12bGzYw
	 1mSO/4xa9lsL+if2Gvjgc6tWDUFtHyRokh0B9bovvAAn7X2iq58gLYbHu53B1mmH3Vg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="R4BDtMl/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2AD82F804E5
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2AD82F804E5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=R4BDtMl/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ95k455606
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=GOLgXQRU3jZYEFjC9cei1dkPzFy
	JMlSg4o1GU3/DsJYpjIWcrPxiIEsOEwvcpYkcwGyAADpcylbiJgb0h9Ljx7mCclG
	DV50vbEnOj8IBQUoF1L0jVf7BAD+qhJpCTsxA3YmDYQV+Ij3fsTIF+2EQrpCJcKt
	63lKeChGdW4OnF6mXOqGer+hFH7RqTrUZY2NaBkvSuqD71aEnJpXGid15CawAMBJ
	aH1D9Yxhqjf8Eif2xOYHmZYON2Jpx4vmtbnFsY6DkvTSUFOI0nX6Nm+5+aQmjdv+
	0St8qr1gR2p8mGHFttA88Ej4AwO10/+kBbXrwvA7h1gOz4HyuNBJfGWChjQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1umt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f32050e72so2546717585a.1
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129288; x=1796734088;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=R4BDtMl/67L3IxPy7UiYSdAH+i7C+E+i+kqgaPlfvv+uvZ5rnQZmcUs+emR32+uBNU
         RFPl8+R2FiHRgadtTo0rBfs7wLZfgJfPKdOsRUtSdIGZaLNXURMBZWNw1lmh0qUO840h
         1gxkvnjIQs3Sf0YIjAUEHnme4Sbn5CRVdPwApuT6mTdCZgzONDDHE/e3paW1tPJE2c4k
         oaW0uM164P/HL+ejRZ3Sy4E0pc7ph/l+Sqz3kuumKHDYFOx+QcpXujHeCeF6mggh6Q61
         8ieJhl3o9nh2jiIwTsNO4Tj2GlMou9J3/zrTqpJXbcyYC2MhFyDaQ7taVV6c2E01Yalj
         9INA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129288; x=1796734088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=vni0xHXpcw1vSGVj9dHcNWyVYQbq72muAlzwBr7b6NpVajImOLSNtddtOCg6ZMDGmp
         qsu71YgTETT1L48ySPBLiJn6M1ZOCYpoDf6Q9n7YDKZ2+HFqlvKiaHY8Epqy6q2GdBhk
         YiTeteOSOVDL1uzq8qEiUiSMP+rEBFuhCLRHju9PU3/P4ts6TFUhOhhIutwrw9WYlmjf
         zR5fTpZZ9oJ9CerQ0tQLihXPz/iY0iHb5r1cFU+auEH5LsHeNkE76wpjeLlFQYHDxWmT
         SlmA8SWy9y8p0XQnR/wVF7kYPRkQxqTWpGidrOm3zTkhwcx4FMDwLp37Bjsj3+5euaYa
         0neg==
X-Forwarded-Encrypted: i=1;
 AL+hErG3tm6SCIZsvyXtXLVfNdZmgP6P0pJ8iSCk9TNrHl/aStaAfuqPVMykuFI25CmvWupNZvhqnNEh82Vb@alsa-project.org
X-Gm-Message-State: APuU4Z9rP0YjjBLUH4UcaAZbq7wKGOhEVmRrKvSV8riEo8Pec/wHpIrI
	0il8JIJ8k2eUwTg65vCoKmGNEH1eLVIpHgQdVhPkQgD5C9AvDEeeJdFouI81mlozQvVnUuyony+
	bqxLNOy0XkAumBxVE6X2UGJmrhL68rFQKMJgpVnsPzabmB8xKqbAZByj7YMkJAL6D7g==
X-Gm-Gg: AZFdTZe0YNwiXJp7rmwSnoxQDp+gWvOykIYOJ9Uh3n0xSODtJCmIm/eCdhDHJKLR0vA
	3Y5xHjD/WATwHwRSgAEi0QCby6n7mzabx1aq5Yi7/Ey7ZHEi9LI/V4ZupvuzCD4d1EYln/IKxUX
	yEfggxTH7jI6ijwUme7LmoGr+fmH/sV+5WDurbjnx6uN+ZdRbYGdFpjsaQMFhSKBt+qyiCB/SO+
	pFundPShLRG/VfAQsa3H2xrOahhPAtUjPcwNHchNv43Q3ZhbzhaskV5l23TATwj/f0qMyubeBIJ
	WUnRyf1HFfy/FC2KEmKNtdaD+dNv6x1Z3MFyWs7ppvOY/UmFiiMq/gmukolfISStCycF0IdAAAJ
	VHLHPxJrLLXfsyaFuEzWJwYNTbowZue3dBZF2KQ/lT5o2aQ4zFa1tqtiSq6MOh71Q
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id
 af79cd13be357-949ba99cb1dmr6737493285a.28.1796129287669;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id
 af79cd13be357-949ba99cb1dmr6737489485a.28.1796129287214;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:06 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Tue,  1 Dec 2026 12:47:30 +0000
Message-ID: <20261201124753.196748-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ewIvQpSxEdZmPVcC17JDp7AfOnU_X455
X-Proofpoint-GUID: ewIvQpSxEdZmPVcC17JDp7AfOnU_X455
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/s+a1u91yqWX
 LkY5dwO2wJmjKwFC40IlgeU4q1pq+90+ULdED5TT9Hh8jjobpl6lDUCZLCQVm7uKn2dFzqHCRLt
 VGLvn92DJH0j7jmAEmFv+sfCx72qZaA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwHPwSSLn3vIg
 0l/YZoQQe4FgUr9c6sinKLi2SCp60HX/zjJWgy2z81cOGQFTZHDdoiqzuF1IlyiiDe4ahKM8zkK
 f3k7TOHY8gpjY9AMAqXV4rfC5EeGHSB/d+LhPdBpF3J6OreMk0DZ1Wc9WuqL8fsgg81TrAPkZoZ
 mAQWN9UbW3FC8w3d9bjB6KgIzscldlh15NbgUssb+FUB9K50m/Xp7KLxeQrKyIrnkbT2jRXUH66
 t45f0Hl5/74v9Xxr097gQpvxkGyPCAETRNxiIUfyacMM+2iSzZTh3QoxRbn9Xl1fH5Kz0wGIBOD
 VK+B0IJEmazMlOp0mduwf2VHsx6T6+b76j0x8c87GgKMj/WUBc8+QRlCsuP+FaGyzesNOJGKXhg
 3pGHWEk5+IcTt+Phtvz9uvPRgkm1OvnzWR1It+O17k/TkHBLSGNd/NCUKemS6BmaNZXYQuS6vRC
 1rVwSdowEDUzqbs/nOA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec208 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=IoWCM6iH3mJn3m4BftBB:22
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
Message-ID-Hash: SNZUEY3Y7W2N3EIOP72XMS6WY5UUSDCF
X-Message-ID-Hash: SNZUEY3Y7W2N3EIOP72XMS6WY5UUSDCF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SNZUEY3Y7W2N3EIOP72XMS6WY5UUSDCF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

