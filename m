Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1BA606A692
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=pA6ZfMrU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCRyZ03G
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5BDB3603C3;
	Fri,  4 Dec 2026 20:46:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5BDB3603C3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413621;
	bh=/yLNOMw0TdW6Y0q2z8gFchHiaRt4DQ5HbIJVn91KOeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=pA6ZfMrUnw/Cx1GAbM96JYhoygy5EmsUAM1y1xmNrHnIfHty8/5iWYFSm9cXnDxFr
	 9viBU8c80z3y1EZcJZJYChHICRh5LJfYMfY4I3qAjR40sjT4aQL7gyAMbe1wJrhlzE
	 mVf+9oR4QQZmBunifPxmA2r5SSX7RQsqfkO6jQ2A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B031CF8970D; Fri,  4 Dec 2026 20:42:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1133FF89701;
	Fri,  4 Dec 2026 20:42:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1C0B0F805EC; Fri,  4 Dec 2026 12:31:53 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383911;
	b=k0V5xu4hPWnC0YTXiF2G0Y/WKbhARehO4X7U3XyroEZMAO/TjG5krIJpoxg9Rp2AvjqK
	 kVZvHtBjBoZbhSuszxdMphKjvdBlWMtea880OvHWWJLWnK7Wb6T7f0sZmuDw9VuVR9dso
	 WjOGJWRTlOz29oSjUhEvDE2CcCnB3sktGlrnpEzSDwjEalKy/Yt/5FVuebVCWc0VfYupS
	 +1f8CKvLJM0PbNxwMvMpHlZ149xYOvMkimD8RMPgQWxp+16A3x5yCIgnHXLtter8UrQU2
	 BB3Xor0gx4cuJ/uOtpnMUBtAFztpdiqTlJ6xzJtjnQovqW8Y0cxRXV/aY5/sXygA4Nw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383911;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=/yLNOMw0TdW6Y0q2z8gFchHiaRt4DQ5HbIJVn91KOeY=;
	b=YcUHu4I+URssK85ekgfJhJT2XO3wzeblrU8kwwyd5kiq82O3d+40GudHjx/a2cO8nHEf
	 LRiVs6uwpmIH2eazVOqGQNrpzcwdBogVWu4Nx4xbdkkzvQ0zEKYpfLxUzX90GGpinFxfP
	 6fnOU71TPOSgOrT3lJabsOTbww4dCWUiEjL8HMa5GEplHSc351sb4DcjCBNwtQ8kvk0ax
	 c/frT5wZ4VxPNY17ildSyBcVmtjNd18SsXSGTbRFoG5DqIA5VgD8n/V8c6Z/LcrLvLLi1
	 AOmwJPxC/pcP4aalazABB0EogxWfHGcPI5tohGpfctHV31n7zrWeHplBAJegQ4xaoog==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=FCRyZ03G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4FEA1F8012A
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4FEA1F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=FCRyZ03G
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIA2n2756617
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=XPSOKtVdWCwW4yHNYTO4F9w0Ule
	8YS7uNPlSqUWqBJ+3CnNCKouIDp0SYFwFlA/8jwlBLU0/NKNfnZRAsWQmfRGH41s
	zqXq1q0b04+c+2Sf65vL65GR8BBfkjkQ8EjZ6GDMI6jQdr5g8gsgnulYAlvGPG/N
	w2x77/uaFdAe2vpdxFkS4aejvBpQvtUGgP91lMhWqqKzE0pu9NxXKhonFS+icxX3
	9qSkuV4MyIlzKRzPGPo8bHenPhOUW6GfRqIrZn8kTRz7ECy1A7DJoyXUh630X9o5
	1z2kCes3QplXqg4hZLn0BB1iIt9Wmg2uhSv02CanTspq2TW3OTDakTGPGFw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13cn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-990835cec5aso560534241.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383907; x=1796988707;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=FCRyZ03GkExgo17BM27M5Gj/+HWGwpKo1dNVB1w/cagzKS6658JD08r7zgXlKAhR8e
         OUGmC4u2aHBo1aqd26eqqLJasOxs92ny28Hgaw1+kBkSwmgck9PnDOHaJrUaVtUtjtHT
         KZTViz3dUfyYEdAGzdkl0NdVT+r3KJIt05/2wtCUuNLXGOvwrPuAbmSsXvdYWmz66Bha
         esu3a6BEOpaioUySqzc+z9JuXNZenA4Rv+B6BDyypS1qLOpuQf492t8D2DBc5s5dR3Kb
         OKKqK3QNYKUxufyypNSLqP7ubV2Hij6bWSKqwbDDpbwg8lZrawGBQ9RUuDF0r9F+OqGl
         vdIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383907; x=1796988707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=qsZH1mY4Vn2UXVlQCVyqtUVf+HL6Ow4sqfCRssEJJ1H/yxvgMiN5eIv51rJL59Lrop
         hVeUcUrtjPEolZgWBsr3qvIU3X6fAnAcVAG4gw+6OcVuwR00903Gn6rd0pZ0zosF3veB
         Ug4GYu2nWSON3zFfUr94Fd9dhL/kAIkrp3O8gCzFSi3jVzexdCcQCAf3pYrYz+5f0nOv
         1G5IRw7LyFW4GEcSQjVRl03hX4nE6xSu+t0scLC/Va5AmImFNbuVyIa7X41xDEbXQdYO
         SP+kJXIh4WjAaT4sgjE36vrW24/RjIrzvmIgLGDfMEv6nNmfXOcRA3jYZFDq0OidSvNe
         /BQg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJUJYLTw+KK3agJ+DOjknNddEHmiJS9RyTmAjEQzzcTGFPL05OIi0dPdE8Afzz27qWbQOkjtdhNGBs@alsa-project.org
X-Gm-Message-State: APuU4Z+jXBxZTTPFga8qTZPRtcPKp9rD6niGLUM01QBboSexKtcoEms9
	TI9JD+AYEDL2TR/ExpreqX7vQvsoKJgZtNvmufagsXMCoOPkyysnXaulSyxJNIsacR0NPhPmQal
	VZ65oZMjRAWhAkmMdWoOzVhq3Cik+qa8kNtpVfbkRThGIn1MlVqKY9mreHEKXE2SLPg==
X-Gm-Gg: AZFdTZe5B5J7K8fNsf55MyZPmQ2bsRnu2U/6FimppdXojC0moHhWkagGduHgnVd36qx
	AAZ2g1Aba/JKnndP7eSn6buygEQOWyMMUVCMxdwc0s9MuvMvRGfSESh77LTNNKmMGvMYClh9tWB
	1yZF+9bK20BxuE6WqbHcyv5yvnZNWwYQA/6+S3GzNZNlJq8cqsqVH6hO5iCe3X2WLSfBp3BKxBc
	KdiHESwTy1T6RSdDjTcPL8kdSpnqHOofCqOywuVyv2FhLB7qb8D3YNDD6+++mBbAcAW67Djek52
	OJO4jdcgTtAPhVStU78Hg5C/0WnDAWNuu5Az/8SROGmgDZIEEO7xNNmxdYrRpTQod8PNVIjLwPs
	koXla4bl/M/kDOYoB9h53aI9nbPF8vxmfBEXsLoFO/epfYMdAIg5KkoY2Sppbu629
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id
 ada2fe7eead31-7dad6acbbf0mr3722455137.32.1796383907157;
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id
 ada2fe7eead31-7dad6acbbf0mr3722427137.32.1796383906652;
        Fri, 04 Dec 2026 03:31:46 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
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
Subject: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection mixer
 controls
Date: Fri,  4 Dec 2026 11:30:52 +0000
Message-ID: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9LLBdS4l8Q8E
 2M9H6TwS79//s8hxJ4sjPNUMV0PwqyrVbUi/mWX3gAyOtJTHGve/WjhcgTcMrfvyPL1ZSus/rQG
 QPE3/CWktyr2cd9pQNTbNzKQyl+JcGOjAQinDltiXFkvKF+WvBa4ReANPgJWdRjpGX5nJmIB4mH
 0+o6v0XZGpH0LRsN4/BH9ehC7BO4DA0rOWTDylaD1LmCJ1sH+BeHf4kfQe7/VflJdUu7uUHv6e0
 NrKcXGfkb91k7Rp+df90Hha/R8wugphFMvlfE8KVW4/oeWBwvzJBUc8N5KhZ/W/x2sRUFPQsNTL
 PgShgLi4unCQvRpVrgesZXpdJ/Ao5YCii8ToTCUFcVNlHP2jKvBqNyQ0zNcyrUKAT9nNWk1QDHr
 suAnctK5w83adgqXXPRmDbqpMvw1IxgxLgaIa3xZCdvyhp3KGOr1NnuQycc5OlZJIJUk9MNG0CT
 GnjTrm5WACaLLJOYnmA==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4a4 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=1WsBpfsz9X-RYQiigVTh:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-ORIG-GUID: gJVWkffrh8yasrBoZ0EsjUM7Txst99gN
X-Proofpoint-GUID: gJVWkffrh8yasrBoZ0EsjUM7Txst99gN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2k1+RU3eAcj+
 Ilw92GqByBLm+lSt7rm1+10cPQee7QWIVSArG/wPsAyy+6rWeKlbgu9qOz3xejRF6fXqRxFb2jC
 0NKfbBgYfInI/MpHGTV5LTkJdot6Zak=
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
Message-ID-Hash: CNEKIGDVYNYG2QRFBSHS7JM5MHBWSHHJ
X-Message-ID-Hash: CNEKIGDVYNYG2QRFBSHS7JM5MHBWSHHJ
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:26 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CNEKIGDVYNYG2QRFBSHS7JM5MHBWSHHJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 5dd7f2c51d5c..f9a3e9cf4119 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/*
+ * "Speaker Protection Operation Mode" is read-only status. Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

