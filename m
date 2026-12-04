Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB6F606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qfjkN8cd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CK60Q5jH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E47BD603E9;
	Fri,  4 Dec 2026 20:45:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E47BD603E9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413563;
	bh=l0g51INLpjQNkjXf+AubqybECqpAZ/Cqm1igz1rqliE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=qfjkN8cdu/kj2KHCs/Ob6jh4G+uDLUy5Y7AA1UDYgxBwf3jXOh3iCg2z9wxPWYNhk
	 J43MlM6FKIrUUQrOJhgElpxlzX7uAMhu57n0lArbcxbWTDOV6NXthctk4W73WJppKN
	 3umNE3VHawqb3aWNtqLMuQaPyOttVTn6oo9z/BNQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AF257F806A4; Fri,  4 Dec 2026 20:42:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1022CF89626;
	Fri,  4 Dec 2026 20:42:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EDCB1F805EE; Fri,  4 Dec 2026 12:31:48 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383907;
	b=PJ66rw6i27h/0Qj4vFE+RDjUD+RNGAb/c/rzWZtlkR0CycNqRrnthwmX/8+RkNTNjY8S
	 O5nudvDrCErNx4cV/b2ZM96ECeJB3LN1mDsEtcm5n4BX5pgrmhywoy+91fbEetSV1uoyV
	 39d1i851vnw/SDDiS4hxUWhMIdpVlXeSRRUe6Ygz51XXXtXwMsN9ISJbLtu4Z7uyeBVi7
	 tKc6J+wJj+KLVY3OTYlJD8dWjT20mMjViVXtJLFaYRHKlgbkue1tSTYo+/eMZMpYGXNx4
	 +W3FHBlTM8WvD3JmAgtWNzl+G/dHmMAvw+JJz2SEK/OJrxZq75GssfoVdsPP+T0BV5g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383907;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=l0g51INLpjQNkjXf+AubqybECqpAZ/Cqm1igz1rqliE=;
	b=SFHHZh/waFYgYtSsCP8uIkTpTmu5iO/NByBLVUC26/04m9onyIDYY9RruYqrtgfV/dVG
	 W65Q/gzebgh3E7JCz+yH3e8t1QPPyY8wSZtZ94mo0jr9YJLPQvWsKFJQlUk+crlTIg3Vm
	 miYgcu+EK4VhJJQcgpqFmLCLvw0lDjxavNQFm1b5+4/0H+nzQesGDJdsKcQlvyngYjCwd
	 QG8xJ6/G/19NWfJpQfEUF2zNSvT49ex5jF+SG1IzfScUq2qNYXPPlmE2q0Q1Lsy0VVf1A
	 PwnWm8WTfxAxBy/3TLTXK9uH849Sf5KyUmwuSOIve8xuKbjtbRSKpsB92siFabSQ2Fw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CK60Q5jH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 910C6F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 910C6F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CK60Q5jH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIA2l2756617
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VeNCnVlQIal
	USPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=; b=QLtlrZFKcfzBRg9sXJPaoJlRG3K
	Q2tWzq9PtBkV6t+raNut4XMVL2sgIWDSkWSK0lXp8JTtLYJbYcokYTbHW+hrJPaF
	zShtjfx0ldmu7N4CFLKp5JoBlid4JgXuL0WHGHh360rxWPsprmXps52LIBzv6GYs
	OuJU/9ibhQjZFeXpP256ojk9OSejdbdJbSQMR9k2bxHdi7Ewv40QUu+uYsnONqm5
	0oQpE9mAGrVfRyCRiSqcIiB787fPgsr4p4bSoQEsOP2Mh7rL7b33BZiU3Cd5EH1p
	ZSJoSwBf52fGxeInMa21F7+Et2nZAy68KZJEGVz3LCKQVxnHvnak7rIajew==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13c4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:42 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-990aa76e3daso179429241.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383901; x=1796988701;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
        b=CK60Q5jHTj7kk6I+OeLIR+GyOQYYjwVxJI6OJteDUIZpw5LsvJW7lz/FmTGnWwY8AW
         c7I8pSely7I+Rp23aB39VSnrAZhPyK4eVly6OS37l0DnnI+yTsBC09JNOAK0nJx90ECM
         QXSX/cZZjRsMsH64h5PhutgT+IIStE526gY+QKx6WuvkiD8XByDMxqHsX4S1k/xSTyAY
         x93KBXxODhUZm4X3ke1FMC1vSOF0GqgT3swgWuehR5PL8SycP/bMakgf2L6ctK8hs0u6
         +yfA9ujctFvqc6jBPmBmkDu7/f+1rojtPXla7e0ey2xxlt/662Pkvvn2zzAJh+YWbyOJ
         Npwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383901; x=1796988701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
        b=Ac02J8qKXCVmTQk51/EsRieTCIkNr9IEbtmfyqO4fJMhjG+fHr1F0ZECNGlLKtghng
         +E6913EH2ci54A2cH4pmnDHQOMCJlKunWuJvCh7ZzOSnkBSVUCANYPTiAF2hg9Frh7uM
         V2pxBL8JTfDVv0ggFRP3lp3aAzphUGq2dmTI+7IifR220s7/1QJ7xIjb8u2FkhhxD8Zk
         aUNG7J21PA50QpeZCPLFxhJGerQlTNYdpSIhWesA9pr97qjqQsHZVAFbmIJy4LfjrEzF
         ADGW9ZbwbPc9yY0yfVSXjajRs4ZZwvKgXdGoRbFVApA+Pop7mxWvQoGGJ46+s8WWIjah
         +PGw==
X-Forwarded-Encrypted: i=1;
 AL+hErFsnaMt6SVRBbUjIl9niKMYtvA0R7j0Vt3qX/WXbiqR458N+XaPJw9Bo88REyqOjWgKLm4i5s9VmJ+l@alsa-project.org
X-Gm-Message-State: APuU4Z9tRujipYviHraXx2rDWWxYuz3IL1QEN0PptYwRaa+UIBNCHaea
	qg+iDnwxYGF7ZoA7tBJ03jkNeSvaOzjD1nHrb6VLQ0sqOnUPzTzEWhFH1V3k6k6iT4Bzr3ndYq/
	TVveYim7U93Gbm+7cnxFGw+ZjC2gN/JjBv/3+x6mWfDhaAAIcQOij2OWejScYasnk8w==
X-Gm-Gg: AZFdTZcsAlJSx7XZmN4HfKjN4LUz8ebk/2N1U1QQ1gg6j/2PC2tmdddktdrLba9KhAe
	2ZNN57tC4kXdo7OQ51Eu1xS3w0JtcavQLbIG2YvEyaxQNHtULCp2yz40r+X26cIX0A+oLsT4Tse
	ERD82jCTdbWHjYBTHYQfTKVWqaEtE12KRj+fPkbUMAXS1Odh80wavU1+zbYY2tFZ7PSGoYpC5VY
	nGAjpcHBoocdHeD9RG75lXxiPk5BP9OPUwKDl549Jq7TXtGMidnnNkHo1jcQ/wyw9Vd2aTkWlaD
	YhX5t/4PTixlJO98LzAyIcZ1Y7XKNdqbBW3WyQT5y+J/XxZH3Ltw3MzFLGAZGb0eO21Wu7CajTc
	x3qRJ7rpjoevs8pgNCcIzAIBmpLfsM0yHrSYiumeqFliOiabiKHaXZqcQlQDni1AU
X-Received: by 2002:a05:6102:c0e:b0:7c2:635a:4f4b with SMTP id
 ada2fe7eead31-7daec8a410fmr1125606137.29.1796383901004;
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
X-Received: by 2002:a05:6102:c0e:b0:7c2:635a:4f4b with SMTP id
 ada2fe7eead31-7daec8a410fmr1125574137.29.1796383900459;
        Fri, 04 Dec 2026 03:31:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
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
Subject: [PATCH v5 12/24] ASoC: qcom: audioreach: cache VI calibration results
 per speaker
Date: Fri,  4 Dec 2026 11:30:48 +0000
Message-ID: <20261204113101.1141644-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXz8+Xy7MWGux5
 8dJx9HSn0ghdLKlQzrOm3slbWgSj7CPcWOdI3nqrv+97/dNmZX/tgwe/WP//ZcPDpEiVZJZfsXv
 7YzGV9Xn3uiQYqF585UGBHtQTxAU2ROnhkRVL1DIPtHNL+Wx8P2hult77yQjtzIyHKH8ajG0RJ2
 QAbMzcXluSYv/jsRFgI3Y9RZPFAo3Gzi4mk4LolLC8+0rsoI3ESgtPtStzG2+0fDmtYG4HdqgWQ
 7vIwoAmdYFs97UQi+N+pPrY/aWsCq9F66DIcbxI5lGx2oiYCoH/TQ3GDgSBzkopnOlsMiEUB2wS
 1bo2etdu8nj4LPdKo6dBTmIA66jbVNjoni3rRGqY9a6J5SqTMb3/s2hcCYj2ZRmAGKxUKyE4RYF
 alePz0BG6F6Tplv3yQrpcEwgNvQwCn/Qktz33sRXByc/jjPnt3RMawoO1htR3WK72F4rOYJxz1S
 bDj0M3369+HvQ3PD+qQ==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a49e cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: qrCaXMvd0FVbxLGyYA2pkZ6qUtbDaEqA
X-Proofpoint-GUID: qrCaXMvd0FVbxLGyYA2pkZ6qUtbDaEqA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4QUkB2zRxjjn
 /dxcnmmbofphgQwZQpUE8b7kg/5JfvFCemv8Z+KGO+UKsPztr74d0tOMQau/k+9ApNezoQ0nS0y
 VTWBYOnuwZhGXT2n1vUhnQCvgVoPm5g=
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
Message-ID-Hash: 3Q6RYYOVJ7DPQKMR6DMWCAF7BVHEOK6R
X-Message-ID-Hash: 3Q6RYYOVJ7DPQKMR6DMWCAF7BVHEOK6R
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:20 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3Q6RYYOVJ7DPQKMR6DMWCAF7BVHEOK6R/>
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
index c7444f8598c8..a187e0b13633 100644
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
@@ -1436,20 +1456,116 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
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
 
 	/* A payload with no entries gives no new information */
 	if (!num_ch)
 		return;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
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
@@ -1489,6 +1605,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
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
@@ -1516,6 +1640,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

