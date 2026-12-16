Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B990606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RJfegHRK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZS/0uwHa
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CC755602D8;
	Wed, 16 Dec 2026 18:08:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CC755602D8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440908;
	bh=EwzOB7H8SderM3Rpz50imkDwRqxhgaZjdVYJALp1Lq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RJfegHRKOVR7YkStD9TvQzZOrtxWqeaA83aHsXTzD3KvzAgx27grsUrQDlpnYtqYH
	 bH2pcWCw7J5BT58Y4vyJGz30ggIagEocjFC/b05Na8Xt7zcv9Ev2esDiTZcPVhv0L6
	 9YgXYcLfX252mjmXMwWT3XaAD2YQJZIXYHQ/QJB0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DFE69F897AA; Wed, 16 Dec 2026 18:03:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7230EF89771;
	Wed, 16 Dec 2026 18:03:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 117C6F8069C; Wed, 16 Dec 2026 09:04:05 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408240;
	b=A3pcH5SKGuF5rIW1m+KTAZbd8ybFqnZH+C4+7F+dO9p/6ANY4WDNlVTWC3sz2B8rM93S
	 +y4gKFXnAOs8e4ILyo+7N1NJik38G6Vckgfpb8/fmWxIbPmFu7pGyh4XrEUhOp/9iAKqC
	 WhY3TUnCMPv99hIDQ/owO7DMDWQbN9BV4+BoMPjZM4XvgcKw4/MD1ODuP5ym7Jq+E9+5s
	 /WUtmkLhFJ7mgxsh/k+bS4LcEhHx0CjCtkZbESTD7OFUNZwJahBkAlCrSmmOIPmkI1qm7
	 ZivQIIsCK0QP5TyzgoVydjsYX18bQakyC4Q8Yk03Wp6udY/yMUaIA7A3D/RFKd//8Ew==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408240;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=EwzOB7H8SderM3Rpz50imkDwRqxhgaZjdVYJALp1Lq4=;
	b=P+s6MnIrYYgpVHU6Z0TqknBovPd1IPmEnOQ6xe/y3NdAgC5yW5CKslwPN9lIfXqcaSfx
	 MoK3BdidOQlrLar7/l2jKIXRxkJmJq33R5MKq6hl5+VVOCTmhmkhc2UK4ulrNF5fDef12
	 WEVLpJDgi28E0EvTGciqQAVqjiDDZNUINxvJYCpXwtzAyU0D5ShzFoZ6pGu+clsrzRY3G
	 WOf+0x6e/pjwmt4wmHb+VAFATj0cTvc8vqIotia4UgS1KTwPmxNWECQ9tQcpDAFZ/sTGw
	 n3PHNrCLcRCf91S6WpCIHTg86Vqbo3HpNogh6rDvYZXLBY6Lu3pztAu3m4VuKzN6wBA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="ZS/0uwHa";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 75087F806A1
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 75087F806A1
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ZS/0uwHa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7rmTN056594
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ycRWiFXg0BA
	S0C/SpXRO690kem4jEEjOXNfAbVzVOlM=; b=aMgSZjNabv9g1pqIe8E6ZIhjnTs
	26nhE9WfK97RPV+Kn66nchhi305v9sOUQxGyXimx5BiWNZ5Q2Wch2wQM8E1B/h2u
	BgLLN2f3MRxuNl6EvSnr2Dq5Wz9wx0z/vPllhJnktzyr9bPCLzR8lDJODGjcbYFQ
	8ZFY7812m00hIEeL7XVb+YacVbFlNbPOP8AcSnXZQsN6/4H2cMRe3DQ+BencctL6
	QSe30wiOtbWDosbOEQR/osLtKOlLrKGQt46rs/WTOECrxdazsc0bvOwbUmoFb5Oo
	doYz8cmv5I+V5dx1XbsTHur50HvpNuIlyKXlr+1KzRhISuKT41rpKQ1+Kiw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5ag8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:55 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dbb4655b2eso310230137.2
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408234; x=1798013034;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
        b=ZS/0uwHaPCMdN/LWENOf0jPzeLSfbRLuL25IG9wlAzQhLx949Mwz7i9vxigBRi/w25
         KDpUnbcRZKzwn61tXr1/h2lcuhk/6F5NHPZQ5PsKeWoFCGMquZ1PphSkIvrF3ET5KiSl
         6MfafGg2Jcl1OoNRyCC7YtRASmPN7ODDacIVKcalc2K3K8BqT0z188Ef5ODwRqFbPO35
         3NGu+jbUUfsnD1ns6kn95msOb5MJbWDiQoY9c6Oy/8mnRE9j8Cm6icoWpSqh/qY1y6xC
         6aqG821wCopQTcohQqC1Pw/1m3In50/OBoT4bhaRDzdF3QpatQkNgfZ3HIAXW3BuJKvG
         YVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408234; x=1798013034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
        b=xDRgoOVl85iytaj9Ix7IWd9PxShnZycf+d54SSVzGabRRQ8iiiH8dFa5X5YdICL3jx
         +L8QFFxCVKx5g8ZVQuC+C8dokYz9Y+Q47ZCuxSpCCBYVIQDEe+PblEZp2znhQN9CQqxL
         Ahyb1hrGFoPv180l4mNdxGBFWQ3VFARTFjAaSJgnSop7i+uUpcRaULk71qqMDi1Z636K
         8y2DZadZ9nyROfQT1zUwwYVRdreBr2+D4ZCnOsP9Akkx5caWIJ36ZXysmJnsEkMepmv/
         skpY31hRFIbNPirix/mwcSLj/uj/K1YB6I/oUz18L6kxIbQEuLk6h/OYan0FnQdU8tFS
         jWKg==
X-Forwarded-Encrypted: i=1;
 AL+hErF6F41ujVk3ozTPpRJR496Txk4gaEOrtrxOjyxGg2ETa4i3DUbhs9QWWtJ5H8jo/S7BtcZEWrHzwofH@alsa-project.org
X-Gm-Message-State: AB4q+uFo/eOTyX8uhi0oALHfO2Jkj1GMz15e60Jf26rE9+flYpWSHYTM
	b+Fg1IwyaRzE6SgvCZSFVDvTl+i/APCues4RNIc94KhpIq3hQJaWq9gBr5zS29gpIg3vYbA887D
	dWinnxzpOXoFyk/tsxq36Jc9PJ766RlQ4kElte3yGXBhVO2yQbGQvBFA5wnT5gh+N6g==
X-Gm-Gg: AZFdTZfA3jfuc5YWtS6VkTs3Roy93TumQ8EcbtI6FmkGohJqiEKmU41qTRU7f2CNO3Z
	9PzQTIsleEVhEF+B4st+xUfgsfdcZ2uLXnkBOrXkq/08UFp/GiRWHApW5a+z696a7oaxs78OTSy
	tjoxk2o6s2aN7pLvKXgonE6O1bRWi+NXpKPENNVUAERaRRDg0M+hWtSg7H3fpoAm3aAtLL8dzSb
	Zinqj46aLuEjcfatphgEnpInpX4EW0fmf3PLzX3xvyN+kzCDGmb/ezsCFi/r1ahFu/trnkkvEW/
	1hsx7xfwah2vVr0zwIRi5WZUE5gxgs/QQBw4ZjFeZdaC3eVBcRpW1zHYEf4Wjd/ecbAZuGEKNJl
	h36eCbF5bnaFG0LLOypQewkA5Qm7Bi5s7ddCs1jvHhs3X9tlJtji/hpQ2x/58wUU6pMCVwrYk+L
	8=
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id
 ada2fe7eead31-7dbd258d247mr399371137.33.1797408234243;
        Wed, 16 Dec 2026 00:03:54 -0800 (PST)
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id
 ada2fe7eead31-7dbd258d247mr399347137.33.1797408233741;
        Wed, 16 Dec 2026 00:03:53 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:53 -0800 (PST)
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
Subject: [PATCH v6 07/25] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Wed, 16 Dec 2026 08:03:05 +0000
Message-ID: <20261216080323.19893-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxs6FsyQQVYUP
 0DDnYKNLnyma3Ovgp1Ey2EC0WrDmDQ2utPwWpafISSKjzjpu6CEOcmkJlsybpHS+MWGiwbiNoOR
 J6/KPd2j0eXofIn56RG+/Qt9Ky3HdUk=
X-Proofpoint-GUID: m7J8oBHiFtoxeghlMqTi3Z2NIuDR9SwI
X-Proofpoint-ORIG-GUID: m7J8oBHiFtoxeghlMqTi3Z2NIuDR9SwI
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2245eb cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0e5Bu+u9bz8C
 GVgFjEGpDKKv2OAIhKzTTX6ZrN7Sew/Y3jQVrBLzrOL2A0MFugiAWZdavI49zHNPcrJdb7re23N
 Hl5sH2b0HwsYxn0UZqBJa2IKWepDtojojgwYdvlr2Ql3u+hnphiIi9/YMD4M92bnxKXhgCVB5zl
 DALSeEA+G9SBgh7d5Xr4CPSZqWSmEWYP8XhGjDPn85x5Q3UOz5XuclFtv7TTXXX5l34mcZkaIy3
 4HAwwHZlqWvBBQ5N+tjZZou1aVXI+pdlxQW1rTAZIleein4e95QAkRwmfG4+/IMJkr99EqLhArr
 hcSwdA9KF0OTpFc+s1lI73obrQux0vo3NC2vxHzk8Bb6Dt08SKkuTUz6Bcw6Fp3qjUVqyC4un4A
 YxymJK8ZB60o00bjEEEbVLCTdReacHRS65x1rhAI00tasc5G8t1zHWxGjJ83yAndle+Idufc1J+
 5V48mQMcKJcj2hoqIzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: N2J6PEUP7I4LZBRYQWINXTX3HRCYCRJH
X-Message-ID-Hash: N2J6PEUP7I4LZBRYQWINXTX3HRCYCRJH
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:27 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/N2J6PEUP7I4LZBRYQWINXTX3HRCYCRJH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 95 ++++++++++++++++++++++++++++++++------
 1 file changed, 80 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..0409e7c5357f 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,27 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, 1,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1804,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1831,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1870,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1906,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 2,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2154,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

