Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACF0606A320
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=nx3Y8k9z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FJj8Nyhb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0e4TSyK
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4C3506027C;
	Wed, 16 Dec 2026 18:07:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4C3506027C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440858;
	bh=pSnvEo+FFbbh1I3yhfPJLISnUEno2QZtGaXu395oBgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=nx3Y8k9z2GLC+4IKP4SYSNvLbTarZiFcdHEcCM6P5klaaZqpj+rbhj7LHRDMiL3GT
	 6pu8FCbm6qoo+KiUieiP/8rfvw4pM/xAHUDIbEUFivKPVUCE1f1VOLnOJouBniWEkn
	 IDmawlmOzzV8nkaLeeOHrQ9rPkKUgKG6XLXPWD94=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5EE98F80791; Wed, 16 Dec 2026 18:03:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DA9E2F897A9;
	Wed, 16 Dec 2026 18:03:09 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C23F1F8055C; Wed, 16 Dec 2026 09:04:02 +0100 (CET)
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
	b=mQdf/rnUP1Tub/20t8G1rUWb0uspTMJ4UU1QFkOJZQGAB5YpfT+7nqlLRt27drKmTy6L
	 v3ltP19tNxljrw09OQ04WtcucVn+rhyyTM68KzO2WsU9FNsllEx+LOfVw7tUSs4qNMT+1
	 FJReFpuFcegaewHhhvmK4ikTHsq+Tc7Cj1l+qXcl7izLNSoBOuyprOqEwtXwN8UrSXori
	 hf94J9DdASZnQsbC3t1XebNvx4cBFhd/HF+z2Mkzkp/mQZk4jHt/pyVPNJXdkPLkHUIcF
	 wxgXIoumF1SLJOfkVmyMf6tRzWo+R2hEsByU9l1SplHoCHmVdSNVpla9AXoX3O9/rBA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408240;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=pSnvEo+FFbbh1I3yhfPJLISnUEno2QZtGaXu395oBgw=;
	b=pyqy38ldrcUcgaJ0G+bNKuZrkAmgfH8xNsX/5Kh0j2h5Yr9AMhrnHmJvhiJ3eB6fL4Yu
	 54vEDy5SluqSHMhLDCWxFiJEWAcT9YG7dA8Nu/sERnqtKJYSGeync9v+aPN4ILKiBewcr
	 FOGavPFMTwICt8Q9p7hcviSoAbn4X9/+uPyR6Sh9WqTGDHQ3FSugi5RJC/gLNKkNBR4Qm
	 HiqQKVY6LrEfeFHaGw35LyQD5jf+8BQRArABnSW4EXNYzkdpu9oInGWGgxF/wmjzHpTF7
	 ZCN4v8NQ9YRezDgA6xYEeV+QspP3pDXcGB9CgmX0irHTdRX1ZVf4ghIFgq+uqL3U7uQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FJj8Nyhb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=i0e4TSyK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 48C1BF8069C
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 48C1BF8069C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FJj8Nyhb;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=i0e4TSyK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7hMcv2025979
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=o01sWxfbkjW
	YVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=; b=FJj8NyhbbLyCAJ3xFvyzkClb9He
	FW68fJjNQkz+MI3mNLdSbnjpbxN+1vCg9z3As2BVKfGbS/Ak64OJtRWWY8kPipkf
	cpLVfi/QiP4I5LGJ6s17l55wo5K8Kec5ZBvWek4AQ2mh+0KzR8qJiOrY/M2DPjrk
	ajAadV8ZEFxRhnnTiddGyvHQVXYm+7lT505C67L11yPLLZEXZcxK7fSIrhnwqWGD
	DyVDK467Jij9pzDJmOyWxGtkszNSAEIshLj3TSkPaFEiCcn8TocS9y87nf7C/tEs
	EnGR8mYuptIJFAHjWvcGodJQ0v7N/OcJreuLi14YW1FtluKQ3ken9fmIPTg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:50 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7cc01d48a1bso1395419137.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408230; x=1798013030;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o01sWxfbkjWYVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=;
        b=i0e4TSyKA85ETg4ITW9qyks6hjY9UZdSgFx1Q42zmJ8b/umtg+pUglviOdTaJAE12X
         2LeuMfzW6ABdYLG7Dg89YsBKT9YsfPf4bd05W6Pwb/2YjVSm7lB30WGH55HOIGnISx3n
         OZften0U7A88j2/OVERGLWslAgo72vCdLPEap/Zs0hZONN5jVczSQUJS03vZLiWSv1qN
         ZwsV5oI1qzoaIf98+a9qAXFMUXRaRCekALR6rImOeMnGzX35F2ghbE+ewZJD09fQ2/H4
         yM144skFGz9WlGsdwRKEWzjQd6jDFJ2jO9PkWimO2GeB4OZtpUdUSdFJ4n3YXrX5qX2u
         N6TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408230; x=1798013030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o01sWxfbkjWYVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=;
        b=JQmQafa/QJCxZRvNjg3UewLsmBD8WCL0VBFJmuKoCK8WkU+ICzKLBEyQRxKS0U9qDp
         lJEM9pQxc3CW5VZkB+BD4JXEbmNtMVZ09cPzW5AGfzUwPPKkmRHD5qzc1PI2K0YqwQwN
         WQmdwJ91HupwcXUhFbBTiUaozqprr1MrlAzsf7qVEbKs6+aPOdmiFfnICiGQj2yTMS2V
         MjMYc7+t+yigFE5vRTjUVSUvkxnU/rLiy+yBWqaKqsDhGs3F8UOthbhVU/OhmI1/xw+8
         9nBtGpysXusyrFHCCDx/eom6+9oMbU2nkP1CwQzRrSw6X7f6oOB7GNVHxRQgC3yA1jPD
         Ti4w==
X-Forwarded-Encrypted: i=1;
 AL+hErFskGi4hSNlCV3pNZpw7HQ6uFGmaBJaGn0Lh5AtIz5oCN+4bLAgc+9O7y+Vo8Kcitf8oBjlnp+/B74L@alsa-project.org
X-Gm-Message-State: AB4q+uFH/0gbDjAGiM4E6Ugy2OfAQ2yW+ql/ujUadFl+dkWDqn8vUI2o
	WpD7p5Axh1qdMNLDb3QIBnlxkRClwDBG8X5IPEMTKL25VvbN/WzBmle6IEf4iCdlGkErtjZa40s
	SDM3eoDnwRIy7RmoDzJdyEcvCasS76cXTPCh/zWI5QxQb9pgcv9DSwIdxtOZLWfbc7w==
X-Gm-Gg: AZFdTZdJSG5rKN+4R/FSJzOxcR6ipFxV09Rxdwfw5dDvGMJZ5F0e8gqVv1cTQmz0akj
	tnPMEaQFS4QfRaBpoqJfWYtFULzhLX3hn24it/k0VgY9MuM64k62Se5/sog+sY1nZYQJNojdyf8
	l8Cf95p7hO87a0L/jTtlB8q/Es+AHb4mUTWihHHU8q1vE1OaeBuCo3QopUtI9JvsADejcTRPDXC
	QWxw3PmOMQpxaMrRxVs3jClmqaWd0hxvwNY/LJDD8Pi7CeYRl/RPss518ofA7HFgvFmMbY+9vaj
	6qCn6obNrfGz6fGtuBm+bi3Npf99Q+qRP6P965kb7MOGOJlewQDbzjQATBxNYtZrZv5rPmUp5pC
	wNnW4KjA7rkgpxltpY+NkFeUaVgug9silCUdGxqZ41aL9+5kUn0juOJIJvJdNmbtcKZvGy88uwd
	s=
X-Received: by 2002:a05:6102:a50:b0:7db:30d6:df10 with SMTP id
 ada2fe7eead31-7dbd24427a8mr328253137.23.1797408229718;
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
X-Received: by 2002:a05:6102:a50:b0:7db:30d6:df10 with SMTP id
 ada2fe7eead31-7dbd24427a8mr328235137.23.1797408229216;
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 04/25] ASoC: qcom: sdw: add per-direction stream runtimes
 for multi_direction links
Date: Wed, 16 Dec 2026 08:03:02 +0000
Message-ID: <20261216080323.19893-5-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2v9ZpOSMGJch
 qZzDB/gTcx4zSVROd8M4eCclNpzMth2Kwb/XWPZGqOp8kDJanykAqr0/YFspOHxvp3Ou6wgddnV
 TXQnFFXum4htaC4gJIT6vBTFPkF2bkc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8iAroW68zmqU
 i/ko6vnAeCRmlyVzfQLJq+NWsFdxlocuQ1ZOA0gPsri4OChvQzARUnEWz+B/T9LnMiJ4Wujh5Vv
 g24OJOl2NbeQKeZFOSam841o6P4oQ6xea6nm9oO9/Jz5Wscyw+fo1VNC1zREI/JwmmuDL3IPyYY
 1rqacYP60h8I6YCQj6mzjXh70qzJH2VQe/KG1OCNCfPuze7Kpw8Xvh3gJBFW/tKG69fbjmeSooh
 GSwh8xbqj5iE2dqOQHJSv6dkBPGEVdCb29qngniTEmX8lvJnK3OG1klxXCaDqvF/pdSX9Z3I5sR
 FLwkt5BB4Qtq3IrkKbcMVWFVhVsgsQKkdH9g/hilayDB6wcGu3dI4ddjAutYoCNLX43A6Rd9CeC
 EuBFtqqOzivbffUXe47XfUpQ8NKu/OxThWs08wrkMOArzFhe2O4ay0nWqbu6MRRYB2B3DMotKS2
 zmOuQGvzZOXoKN0mMPA==
X-Proofpoint-ORIG-GUID: 35CgBjWrVb9YB-0NKOmBHRIG7Hil57OC
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=2TSobB62UadS9aKJQWQA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: 35CgBjWrVb9YB-0NKOmBHRIG7Hil57OC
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
Message-ID-Hash: NT55M2BAPZ7A26MJCWM7QVSWHOA44B3J
X-Message-ID-Hash: NT55M2BAPZ7A26MJCWM7QVSWHOA44B3J
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:26 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NT55M2BAPZ7A26MJCWM7QVSWHOA44B3J/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

A SoundWire BE link that sets multi_direction_codecs carries codec DAIs
of both directions on the same cpu DAI, and each direction needs its own
sdw_stream_runtime.

Introduce qcom_snd_sdw_setup_dir() and qcom_snd_sdw_prepare_dir() and
call them for both directions when multi_direction_codecs is set. The
first in-tree user is the x1e80100 WSA Playback BE link (added in a
later patch).

On every SDW link the stream is now named <cpu-dai>-Playback or
<cpu-dai>-Capture so debug output stays unambiguous when two runtimes
coexist; qcom_snd_sdw_alloc_stream() does the kasprintf() and
qcom_snd_sdw_release_stream() frees it alongside sdw_release_stream().

Also skip codec DAIs that are not valid for the current direction when
walking set_stream() and set_channel_map(); previously both were called
on every codec DAI regardless of direction. Codec drivers that lacked
set_stream support quietly returned -ENOTSUPP, so this is behaviour
cleanup, not a fix.

qcom_snd_sdw_get_stream() no longer has any in-tree callers and is
dropped. Lookups now go through qcom_snd_sdw_find_dir_stream(), which
filters by direction.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 272 ++++++++++++++++++++++++++++++++-----------
 sound/soc/qcom/sdw.h |   1 -
 2 files changed, 203 insertions(+), 70 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79788..c070e158c2ea 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -5,10 +5,56 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "common.h"
 #include "sdw.h"
 
+static struct sdw_stream_runtime *
+qcom_snd_sdw_alloc_stream(const char *cpu_name, int dir)
+{
+	const char *suffix = (dir == SNDRV_PCM_STREAM_PLAYBACK) ?
+			     "Playback" : "Capture";
+	struct sdw_stream_runtime *sr;
+	char *name;
+
+	name = kasprintf(GFP_KERNEL, "%s-%s", cpu_name, suffix);
+	if (!name)
+		return NULL;
+
+	sr = sdw_alloc_stream(name, SDW_STREAM_PCM);
+	if (!sr) {
+		kfree(name);
+		return NULL;
+	}
+	return sr;
+}
+
+static void qcom_snd_sdw_release_stream(struct sdw_stream_runtime *sr)
+{
+	if (!sr)
+		return;
+	kfree(sr->name);
+	sdw_release_stream(sr);
+}
+
+static struct sdw_stream_runtime *
+qcom_snd_sdw_find_dir_stream(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct snd_soc_dai *codec_dai;
+	struct sdw_stream_runtime *sr;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+		sr = snd_soc_dai_get_stream(codec_dai, dir);
+		if (!IS_ERR(sr) && sr)
+			return sr;
+	}
+	return NULL;
+}
+
 static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
@@ -53,102 +99,165 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 	}
 }
 
-/**
- * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
- * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
- *
- * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
- * Soundwire stream runtime to each codec DAI.
- *
- * The shutdown() callback should call sdw_release_stream() on the same
- * sdw_stream_runtime.
- *
- * Return: 0 or errno
+/*
+ * Allocate a stream runtime for one direction and set it on the codec DAIs
+ * of that direction.
  */
-int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
+static int qcom_snd_sdw_setup_dir(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
+	const char *cpu_name = snd_soc_rtd_to_cpu(rtd, 0)->name;
 	struct sdw_stream_runtime *sruntime;
 	struct snd_soc_dai *codec_dai;
+	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
 	u32 rx_ch_cnt = 0, tx_ch_cnt = 0;
+	bool used = false, any_accepted = false;
 	int ret, i, j;
 
-	if (!qcom_snd_is_sdw_dai(rtd))
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (snd_soc_dai_stream_valid(codec_dai, dir)) {
+			used = true;
+			break;
+		}
+	}
+	if (!used)
 		return 0;
 
-	sruntime = sdw_alloc_stream(cpu_dai->name, SDW_STREAM_PCM);
+	sruntime = qcom_snd_sdw_alloc_stream(cpu_name, dir);
 	if (!sruntime)
 		return -ENOMEM;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		ret = snd_soc_dai_set_stream(codec_dai, sruntime,
-					     substream->stream);
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+
+		ret = snd_soc_dai_set_stream(codec_dai, sruntime, dir);
 		if (ret < 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to set sdw stream on %s\n", codec_dai->name);
-			goto err_set_stream;
+			goto err;
 		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
 			continue;
 		}
+		any_accepted = true;
 
 		ret = snd_soc_dai_get_channel_map(codec_dai, &tx_ch_cnt, tx_ch,
 						  &rx_ch_cnt, rx_ch);
 		if (ret != 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to get codec chan map %s\n", codec_dai->name);
-			goto err_set_stream;
-		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
-			continue;
+			goto err;
 		}
 	}
 
-	switch (cpu_dai->id) {
+	/* No codec DAI stored the stream; nothing to track via get_stream(). */
+	if (!any_accepted) {
+		qcom_snd_sdw_release_stream(sruntime);
+		return 0;
+	}
+
+	switch (snd_soc_rtd_to_cpu(rtd, 0)->id) {
 	case RX_CODEC_DMA_RX_0:
 	case TX_CODEC_DMA_TX_3:
 		if (tx_ch_cnt || rx_ch_cnt) {
 			for_each_rtd_codec_dais(rtd, j, codec_dai) {
+				if (!snd_soc_dai_stream_valid(codec_dai, dir))
+					continue;
 				ret = snd_soc_dai_set_channel_map(codec_dai,
 								  tx_ch_cnt, tx_ch,
 								  rx_ch_cnt, rx_ch);
 				if (ret != 0 && ret != -ENOTSUPP)
-					goto err_set_stream;
+					goto err;
 			}
 		}
 	}
 
 	return 0;
-
-err_set_stream:
-	sdw_release_stream(sruntime);
-
+err:
+	qcom_snd_sdw_release_stream(sruntime);
 	return ret;
 }
-EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
-			 bool *stream_prepared)
+/**
+ * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
+ * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
+ *
+ * Allocate a sdw_stream_runtime for the substream direction and set it on
+ * each codec DAI that is valid for that direction. On a dai_link that sets
+ * multi_direction_codecs a second stream is also allocated for the opposite
+ * direction.
+ *
+ * Pair with qcom_snd_sdw_shutdown(), which releases both runtimes along with
+ * their allocated names.
+ *
+ * Return: 0 or errno
+ */
+int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct sdw_stream_runtime *sruntime;
 	int ret;
 
-
 	if (!qcom_snd_is_sdw_dai(rtd))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (!sruntime)
-		return 0;
+	ret = qcom_snd_sdw_setup_dir(rtd, substream->stream);
+	if (ret)
+		return ret;
 
-	if (*stream_prepared)
+	/* Also set up the stream of the other direction on such links */
+	if (rtd->dai_link->multi_direction_codecs) {
+		ret = qcom_snd_sdw_setup_dir(rtd, substream->stream ^ 1);
+		if (ret) {
+			struct sdw_stream_runtime *sr;
+
+			sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream);
+			qcom_snd_sdw_release_stream(sr);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
+
+static bool qcom_snd_sdw_stream_preparable(struct sdw_stream_runtime *sr)
+{
+	return sr && (sr->state == SDW_STREAM_CONFIGURED ||
+		      sr->state == SDW_STREAM_DEPREPARED ||
+		      sr->state == SDW_STREAM_DISABLED);
+}
+
+/* Prepare+enable the SDW stream for one direction. */
+static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct sdw_stream_runtime *sruntime;
+	int ret;
+
+	sruntime = qcom_snd_sdw_find_dir_stream(rtd, dir);
+	if (!sruntime)
 		return 0;
 
 	ret = sdw_prepare_stream(sruntime);
 	if (ret)
 		return ret;
 
+	ret = sdw_enable_stream(sruntime);
+	if (ret) {
+		sdw_deprepare_stream(sruntime);
+		return ret;
+	}
+	return 0;
+}
+
+int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
+			 bool *stream_prepared)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	int ret;
+
+	if (!qcom_snd_is_sdw_dai(rtd))
+		return 0;
+
+	if (*stream_prepared)
+		return 0;
+
 	/**
 	 * NOTE: there is a strict hw requirement about the ordering of port
 	 * enables and actual WSA881x PA enable. PA enable should only happen
@@ -156,60 +265,85 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
+	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
+	if (ret)
 		return ret;
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr_opp =
+			qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
+
+		/*
+		 * Only prepare the opposite direction when it is in a state
+		 * that sdw_prepare_stream() accepts. ALLOCATED means no slave
+		 * ever attached (e.g. VI feedback off); RELEASED can happen
+		 * after a prior hw_free removed the last master.
+		 */
+		if (qcom_snd_sdw_stream_preparable(sr_opp)) {
+			ret = qcom_snd_sdw_prepare_dir(rtd,
+						       substream->stream ^ 1);
+			if (ret) {
+				struct sdw_stream_runtime *sr =
+					qcom_snd_sdw_find_dir_stream(rtd, substream->stream);
+				if (sr) {
+					sdw_disable_stream(sr);
+					sdw_deprepare_stream(sr);
+				}
+				return ret;
+			}
+		}
 	}
-	*stream_prepared  = true;
 
-	return ret;
+	*stream_prepared = true;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
-struct sdw_stream_runtime *qcom_snd_sdw_get_stream(struct snd_pcm_substream *substream)
+void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *codec_dai;
-	struct sdw_stream_runtime *sruntime;
-	int i;
 
 	if (!qcom_snd_is_sdw_dai(rtd))
-		return NULL;
+		return;
 
-	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		sruntime = snd_soc_dai_get_stream(codec_dai, substream->stream);
-		if (sruntime != ERR_PTR(-ENOTSUPP))
-			return sruntime;
-	}
-	return NULL;
-}
-EXPORT_SYMBOL_GPL(qcom_snd_sdw_get_stream);
+	qcom_snd_sdw_release_stream(qcom_snd_sdw_find_dir_stream(rtd, substream->stream));
 
-void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
-{
-	struct sdw_stream_runtime *sruntime = qcom_snd_sdw_get_stream(substream);
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr;
 
-	sdw_release_stream(sruntime);
+		sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		qcom_snd_sdw_release_stream(sr);
+	}
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_shutdown);
 
 int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepared)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
 
 	if (!qcom_snd_is_sdw_dai(rtd))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (sruntime && *stream_prepared) {
-		sdw_disable_stream(sruntime);
-		sdw_deprepare_stream(sruntime);
-		*stream_prepared = false;
+	if (!*stream_prepared)
+		return 0;
+
+	sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream);
+	if (sr) {
+		sdw_disable_stream(sr);
+		sdw_deprepare_stream(sr);
+	}
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		if (sr && sr->state != SDW_STREAM_ALLOCATED &&
+		    sr->state != SDW_STREAM_RELEASED) {
+			sdw_disable_stream(sr);
+			sdw_deprepare_stream(sr);
+		}
 	}
 
+	*stream_prepared = false;
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_hw_free);
diff --git a/sound/soc/qcom/sdw.h b/sound/soc/qcom/sdw.h
index 061a63f1ac52..4a65f32b509e 100644
--- a/sound/soc/qcom/sdw.h
+++ b/sound/soc/qcom/sdw.h
@@ -10,7 +10,6 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream);
 void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream);
 int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 			 bool *stream_prepared);
-struct sdw_stream_runtime *qcom_snd_sdw_get_stream(struct snd_pcm_substream *stream);
 int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream,
 			 bool *stream_prepared);
 #endif
-- 
2.53.0

