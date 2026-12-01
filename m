Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75980606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WR+a1517;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHeYwgMd
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E1FD760754;
	Wed,  2 Dec 2026 12:02:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E1FD760754
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209351;
	bh=OQb4cAYRIuqk97xfqFB11Wr2swYVgBIJKl8Cd1wPqlE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=WR+a1517XpMGK1/0MGz4gqPABZDgviJ3ozPnKOUpFt+7Qvq8MmCucxPulf1IDjBbW
	 cnifbO1dWoBuwBoyHJNL379GmuDukSChGK0l7pyyegeQSpNsutV9J+Gx6+xy4RLYYh
	 7dgVd4+7U6dZkV0hYIJMOVnUCmS9nO7dUZP71ueU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7E117F89EC2; Wed,  2 Dec 2026 11:41:26 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B13FCF89EB6;
	Wed,  2 Dec 2026 11:41:26 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 46A23F805EE; Tue,  1 Dec 2026 13:48:57 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129327;
	b=Kt/EZxL388zcEmfC5qH7SpeLj8D5r9DctM4zg7d9UHVTIb001RIRfcxziZ235/GOHk8r
	 VFfN3yeXr4JtZ0ZHY6vFo1OcTVZXLd54It/j6kP0D2qWvpz/dLoCejQBFh6qSAfSFebth
	 DglkyxrQ2JhPo3m3sj4vVEiIPd9Fb+mwlcBVGTVsjYmnopFYPFI6xAfKpoDLBR5Mq1cZG
	 vdGbpdhHLg3wz9m2t/ikZoqBQuBi0YvHkJsp/Llvd1G99c1jWn1X/lARtZ3tCm0sJv4y3
	 hX+a0Gn5f3lpeRDv/r4VxoLvTXIyIOs2vGhHIhMmI6n4LrbAxqMKZzfXdz1lgZ0LTJQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129327;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=OQb4cAYRIuqk97xfqFB11Wr2swYVgBIJKl8Cd1wPqlE=;
	b=Xx3e9kqy8Si+ju6ROQJFkJunQbBhFtj4nFhAjHCJCNUhEUggKsJHK/h4FeIWEi4NoPmf
	 cFmnPWwYJ0lMD90mMyVNCKXr6r1yDazKZ8IxuD+St4gbAKDmxyc9OLk+WRPWYFD+MPYW1
	 65xIyarTxEmBMfe3G3FAYfYhX31GGIf9DlvbJHTZSUROWxYJevF3fOEg2h/xPrC6BlDqh
	 9mxZ22GsW4puj9twHqfm6fwgK16kGTUUPOHteffOVZ0p8yr3BzwzfdaG0DQjk6Sul7OlC
	 tLHNsN9NZjy80yYCLfwIpoioMRXjmeVfnJO7NKwTmqe9iElZ11w9ckXxaZ5VZPzS9Yw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=EHeYwgMd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 74F56F8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 74F56F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=EHeYwgMd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQQVd2313414
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+d8c0i3hNU5
	mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=; b=iwZ09V6lj5wuiOOIQ54sygbANgi
	Ez3l6dW3jJboCbQtdzOEulKTHImxQuS1XwqAA0vhWMAtJS6X3xP8Q4ooiwA0kfI+
	4M6dbVtueBecd6GQd34C4rtiGvS98DkD2i/dl6uR/XBY6xz3GWLh0EUDdf+QyHxf
	wt1PQYjqAAoDZX4LY7T2p176sJKhdJtaguKrObLSkkDVOyDnWUDuA1/JwTIsRCpU
	HKEdCwGNEhOeQw+7jFmCwmkmbKEBbYGq9AipbNGq24sp6hsnydtqvX/Mlk5SmXhs
	6VMcSntbecwww+TKcmuna3gM/1xKylG5wFA4rLo8H6PL6mC0Dsp3goj5Jzw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62ca1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94961ed97d6so1929330485a.1
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129322; x=1796734122;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=EHeYwgMdgyMBJ6naQT500oVtKYrNy6S9H9nfVc5cOTpT5LORr+y9PCa6Gi8aFF78dI
         opSYsxY/kvWuPRYIAwx3i+slGxKqUbgDWAwkCwnxIlbsuJYwmOn2EMnAJo2sXGfpvXP8
         IzsGa7eTiuUbA3mohD93Bl46k369sP3xn93aidIeiWJ5LIm5iuDpBLV4jI8ad7XNdVQr
         57WK4BDnx1EmX0cNV+E7SGcTngQ47tVdAmK6DUWl10LA6RXwl2kmRPi3WwOBbASfWQFf
         AyFjCr8HyEWNqqEB1oETF0vfhhmbjyfeLF/QFnuD6e4+GJ1tod0Ssb90JVMYsO2N5R28
         7ypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129322; x=1796734122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=PawPJOYXYEj5aWzlP7S63KsBOUGobp9fhu9MuDlwxQFvMAmR+NXI6ATrOfunBoIY3S
         /9CgeN4En+jT90WW6TbOFhmnf+9NUeKaEaAmCH28XaxISkmFTiaEoee2c4t+haJJrpnd
         nWdPVIitNqPZ+piV5nED5TkOovqDhWqN+zCFzNJxu5XOWJJ4OH1xhpMo2gblfD/XQGrv
         gxBMPgulFDEV+8YETZaWvgl8iC6YTRPHMFVENrrtivMtv2/+fqP7PlnCyndI5SnTtl2e
         5ntTrLsUzeoiQh6tl33nG9YPkBZqZZZhdjTXcuRRUCADEbe0fXfGLhhZPU4UbzQF6PZl
         1LGg==
X-Forwarded-Encrypted: i=1;
 AL+hErEQBiXQK8tCMDqApgp770XRzQUBQK5WQqxay/lOVXPxFJfzme8BICiUgLCMp56uRTTLHvPAR9/E+j/C@alsa-project.org
X-Gm-Message-State: APuU4Z+YFnSRrWVGUjq243vePg7VEsXZrh5wgveFJ6mC3p8vqeYKuyHc
	aOKFZEjth5OCrlUmecucrbEGwvxWVK99OMG7Cdw2PbUTySehMF8tOuctk17VyBEI2pwyd1Y6I+l
	0tL/WQJapAQg8KGsUsNCH6+IhGQnLbImo/B1TR9VxqzYTMaQ5BAgQDLXj19e3CdFSWg==
X-Gm-Gg: AZFdTZedCRZugqolCyfzHswxfGP6Z12FcI95DXSFJiadM9x7NQhO5VTdfzqrxEwXiMu
	CuQ1ocSkx0yqHt8noDz6p3NckO33HKn1/1VdocGgU3KDFUX6Z8En5pUoV7HR+lsisBsyBYuVhDF
	IKnzGj+6AfXhsqVJZMGuLIRgun4WwEjqzruCPH2IJB35yuehEyNMIc5gex3i7P/LpRWRiOYqXfp
	itBJeNLA8ULjqJFPBSubKg5GvBbf4ltpsZFAHhz6hqlRwwIYALD2khCD2yQabHfU3p+++P1uCP0
	NivglMi7WhQvRcRAIN/NfxQcACLuxBXhymFZ3OqiFk8ZelBEBj9krMlY35evUWBLASRNuhmv09/
	qNTaFbMfsZuEfbZJuxKslpnmERp17OGZy1FwX9FVZpIHObgmaKwH/0uRG+/YhRWkr
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id
 af79cd13be357-949b3402246mr6409564685a.3.1796129322186;
        Tue, 01 Dec 2026 04:48:42 -0800 (PST)
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id
 af79cd13be357-949b3402246mr6409560485a.3.1796129321712;
        Tue, 01 Dec 2026 04:48:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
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
Subject: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
Date: Tue,  1 Dec 2026 12:47:53 +0000
Message-ID: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXy4VDJkstci4g
 lv0hCUo57AZ303RxwM4Gtam7DRHVjkg+jbT+487C5Xjn9HjTRZvtWZ3L9aHyCX1N+4eG80Gr4vv
 gzWGrZ7DbQx+4cszR6oQ6bgbt0rb+lY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzSiH9p0ge20d
 4guZZMz80NiH76UUNiP+IIp/sZyC4ltfzU8TWHShHXpQGjJzWP2uS/xolSXwVW1Y6r/vQX5q7++
 GOs9tbpwgoZDqkf7UIP2IAweGVSqyDE2W+NTA3WDeQxsWvLvkFg/2el8aRHwo9ThioAivKHQC19
 BnuRIhWea9ZlzpEwv9VQ69DJKhho/Qi1xTJ+CrjcCb7fWfvm/1MD9CLCWXWx759th00jtqr+urk
 KmVYWfYNT9SFnoBKjMVNgY1WM4JeNj64wykEyfmLNwXE5fND3T/0/EwKiBJog90Oduwz+qS1YzW
 ts4qKKdbM7Gdic6k0w9cdFuGTTiehzBKXveRrEg4JNbt09qd4YQl8rvbXRztkMd70Nh89rZvQ2Y
 nNMSNtID11LFZlLnvXfopetLfg00rc/jNyVio8NYUdg4inxxWgM7k6P90nlOvbLeb9aOACklZCP
 vwCfxEEFo253op7f8PA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec22b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: GV7DFd9g6HKnExHSvdW0d8Nt_SdH9EyF
X-Proofpoint-GUID: GV7DFd9g6HKnExHSvdW0d8Nt_SdH9EyF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: OCXG7DTGLD33MZYMVSMNX7QRU3UKEO5D
X-Message-ID-Hash: OCXG7DTGLD33MZYMVSMNX7QRU3UKEO5D
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:00 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OCXG7DTGLD33MZYMVSMNX7QRU3UKEO5D/>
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
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..c5fb20ef9f1c 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1352,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1364,7 @@ right_spkr: speaker@0,1 {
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

