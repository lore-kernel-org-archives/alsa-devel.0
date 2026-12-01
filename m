Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D22606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RAHzp07D;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/glPxUd
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BE445606BF;
	Wed,  2 Dec 2026 11:58:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BE445606BF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209128;
	bh=NYkMObcPB6OvS4rYhM/zTfV4PWZqDx0dVGuDV0KJdKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RAHzp07Dhr+PIHWB94CHf4XuvFz8vQ4cYPuM7KXEPu0oxKnbgBjqY33dG/JkTUAB2
	 Wwv9yhP77IYi1ovLnNEdeL6/JfGGWhlbtBvFBLVnHoBIRribQhBTkrABvZsngVwWgc
	 tKxydYx3aCcOdFjyMUdKSkt+/aycUUNPr2nkcHCk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 94778F89D9A; Wed,  2 Dec 2026 11:40:22 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 49A3FF89D97;
	Wed,  2 Dec 2026 11:40:21 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 48954F805F4; Tue,  1 Dec 2026 13:48:39 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129307;
	b=gJKyJSAYl5iQxqOIA18Ipucy+kavTQkl1o5oiApd/GRiMnd9FAtT2vYu2wgdrH0c9AIb
	 jhLohcjBOhiEnftRCoxn1ywxD6AZlKjqn4a5yJ5yix8cP8dVLytSwX52vYpnl/TOZ6lj8
	 2CQTdFckBeY7jNd9NtXvZCAWlilNzPEwV/CK1Y3wBU5DzzzvNYFOtlh9tV4XA2t8nOdol
	 XhBPFAgD4Vi+GfrFKFR4bvCTtuxjLUe5deNpkjQjboOKFfuj3ImWB71VYLXvbIXBZ4Efu
	 SpDPiDorQnJffltdQsnTUOc2wiIWwnNk5vvwA7gAR8fuvRfh+d3NKYIQS33rURLTBYw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129307;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=NYkMObcPB6OvS4rYhM/zTfV4PWZqDx0dVGuDV0KJdKg=;
	b=SBW+iMUEDeVYMQ1OHIeV4Rj5AGOAKqVvQuk0Gl/NN1pHH4GxIluSWazwmbx2JQCnBSte
	 WY4kPu/bVtIMimDpK78norIvFK+ucexx2DyGTJLHZk1JsOZZANh0PwfnEwWMeWOX5k/5M
	 jQrL79yYfJ9L67d4GQZoBYJujUVcZB9qecn9944IIXSAKMVm7iPKRYRcH6eeAFirp+XDf
	 ceThnGkDeVOLqhKao9uvccr9LwKqe2rm9qfrfyoJ7UvuLeOpKM5FIuzn5YMpsSlvMSILH
	 tzflNlQlyEIolHpC/M6oPJGZ2+ch12U5akJuTAqdocLKhvnm19MpDr01OzgkqKzV/kg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="I/glPxUd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A4C62F804E5
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A4C62F804E5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=I/glPxUd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQI4K827625
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=f48GyphlVleb4YDhUgijwaWYIiG
	fHzEZAcFoqzaARIwoNyVW/vOKl1K74LYrdAeQQyPW4ajXoSx1F1I2B5PCV5rfdrJ
	7RWFxq50wD0yzmX4kxo8KhKRXz8vKbszmRvgn7CMC0DHU49Nt9LbjzJ7igWkEWth
	tniLdiIYKJYpz+pwkULR4233nmImH2rj0+D2eYDSwM1rZlPjSVq5DiMmNxPotjpC
	tYktYkZQnWT9Dq1xZZrwSvYrp3JCOtAhTEUJELLnxvP7rolMS93R9ZII9g9wdy1y
	aNY9mPwC0GBmrIauEmIenwIFTc+d/pqswnEedbrbX4e2iQlpOdurHvrx3uw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts227x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93909014c85so334850385a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129303; x=1796734103;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=I/glPxUdrkY2qq/q6Md7QWt63nIeqCtoF/GnFNhPp1T/twaDG8R/pFSkN7Y+9/QTwA
         +bUNiFsgRb+lncC/dlG0ShEYSMZFr6cgZlVACcWkExFMyr9StUrVfVvuzhu9bSpUqyNi
         EV0/15+6dJa68Xmg6b4AhVPShBfJoGZICO4hXbaO+cq8NkBNL4NBj49uabW9X7kY2q6D
         EvyTAH4q88fTjSxSlsflfCQbLjGYMSCMTfqhXryQdzmx/XJj99WS+3KdF3oOXjKfmWm7
         UruwlTzHwFu+fExLAwN3WuDbZQ/DWYRESa09BGSNk6yob+5THa+6bBNgeVE1KceasgNa
         g7WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129303; x=1796734103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=tN+ziZ7Mp/uwTfWJowNmSaEWACrcaf7WVT7/AGgxLFc64/nqmae24EfQFGoTgR4x9z
         tlUvbyQEfjyWY1nRlqGrZ9d3qw0kpTtp+kF+TclspFmIo6o1d9ORya4KsWl5/cvD5u0T
         dlRJ4kxA/Bf0CklNbLnk9qxUjN7yXJHHp2M+EspaoRa1StwezIrWo0twKTuJ+RC3/5/r
         36pih0HZ4L5gxKc3Cz50cjtTaAx13k0JuN5/SzkseYuzYWgDE2Fw3DBaASmLvh+E1IeS
         A7ODMANMM90HQ0eTOoZ7IoBt5uCh/6VRSQNcbAMQwIlog93y3jiueHeC6yiqu2Be0YuP
         PguQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHufKHgrRDzrez/VBKF0o8hWH55jylNlJPcbQosNVCz8QPWp3B6MwQKJaksvPXUU2+w4C2W17NWrctn@alsa-project.org
X-Gm-Message-State: APuU4Z+nGcO8JznCEYvZ2BQFGXrzkud7pNM+ElQpG9pnM1qTyVGiECeq
	hNPjK55iWHAM+6pxRlGUV11Cv7zY95zCLRs1gqg509xsGod8eN3VTpplgMC4Q8Oev5CqFc1Ytx3
	52FnCMVknhrwlRhtDdIm3rX7/CVoM95QGUQirYEzPXhECX1XpYyDdKEImDeN8iVQicA==
X-Gm-Gg: AZFdTZfITtErs9pa7TaN/3GHyozeha4WXqdIvpAOyGbLrv6zT63HlQOVME7Sj9EkmRi
	ApSL59KdBYY0dM52Wlq7RAknZxzmvYJtPKnhB+tQwdnXdACNslJTXJLxQaWFDYbJMc9LlSmn2W0
	jnOr2aoIBn++8xawpuQuPRvxHD4Zm0t94Ewq9U+GReoDxkdIiKya9OwixbEQu3Gt2VTLFhSf8g0
	lxZgHm20w5VlU7UCdUWuZAlTs2Pkcg1pVzPbBivOTDf9VkkOTkDEL6dwLTm4b3qebpPtT2VTWiP
	rKMJgzEDM2HAu0eYy276DDUrqncshLdWCDgAtPYzlU+HeIBxWPRrKUmKdZ8X5q9W0V0BskGfo+K
	aV49viHN94WIMHjS4LW70C5q522rjwAfc0B38m3gR6yt9Lk+eLXAVozMG0uRO0LnM
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id
 af79cd13be357-949baa0d7a2mr6674980185a.60.1796129302799;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id
 af79cd13be357-949baa0d7a2mr6674974285a.60.1796129302318;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:21 -0800 (PST)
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
Subject: [PATCH v4 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Tue,  1 Dec 2026 12:47:40 +0000
Message-ID: <20261201124753.196748-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzkgw9QjLIo2i
 jw3f0q+iEUqnvy/y6VS/n8N9fxUJ0tXJSrnO20IUo7tLAX/BtAsqM0vCvYF7YSO58zh96RFtvnG
 ke0wyAQbH91qRQYkUYnY/Xt/VMLhU9KhKY/aaekLvEBWCa2gB1hQJ9T+hpLthlrsropFStI883t
 hgg0rO1uRxoxbUK1I+LfG/PVR9EpB3tbJwe5DofXLnW1uvkh900alEMlVleHR7LiiuojLLLE95O
 lTw5SD8ZJSrop2EMgDcUfXLtZrYZRKk+WEkuXq+mEcZGX156ABPA8fR8ftoSx6OBOKR3uDVqyGc
 hShhZ6YR4cSlgiEGZvpz6PL8QV1yIK7cF02dTZQwBmekz7Qdz65wFXFyIvn4tRF890Yjt6m91v+
 HGVx7cz1NdKkuOJPFC36vmaaNx6CRNHW0fS/qDYeN4+ME3fNQo13Pv/xK/9yU2jX8TwqUEW6YHH
 rx15V/LyamIo9pHC5JQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX36kKTGKY+hJj
 bs0XYvAAs/x9B1L3ZaxN5fgVjEXBqOYyTMHOSuNEAG8EV888Pa5JzbcgtlV2T8ZUlRr6URCvZ+0
 YvsjHKfQ1SMBYVBr4/Sx25J0v4WYpME=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec217 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Z8C65yEvlp9beXx6HADrMp7jpf60W-W3
X-Proofpoint-GUID: Z8C65yEvlp9beXx6HADrMp7jpf60W-W3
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
Message-ID-Hash: 63UTPIOEK7QFHKQOEMVMKUT32YWNJWNG
X-Message-ID-Hash: 63UTPIOEK7QFHKQOEMVMKUT32YWNJWNG
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:23 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/63UTPIOEK7QFHKQOEMVMKUT32YWNJWNG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

