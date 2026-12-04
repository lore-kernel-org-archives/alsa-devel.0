Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F413F606A68E
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=JS8758Wi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hw3jd81N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d7dCFk3+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 818B16033B;
	Fri,  4 Dec 2026 20:42:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 818B16033B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413333;
	bh=DUMdg0FCKkWoSuZChrkjgCQwgOsiGP7uHR7JHFvaD10=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=JS8758WiuWH2UsC4DglcjbSq8CgeTZWkVnkLs1Q4a/diJV0XCc6aQfE/YaLrswwBN
	 AvepaSWrNXF62uLrPT6PN8nJBCrjQhM3A7mdWWEXykIAYCv/KikCPwsb4K/0Ke6koH
	 U9G8FvQLhZvRRLzv4Nm6BMF4NXrDaMZYSwacWRWE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 76C2DF806BE; Fri,  4 Dec 2026 20:40:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1D21EF806BB;
	Fri,  4 Dec 2026 20:40:43 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4FA9F805AA; Fri,  4 Dec 2026 12:31:31 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383887;
	b=SIA4uZdKrjslWr00XLAfODFg6MRH4p/EUmJdfeQsONeFSdzoXfrf42aVuzG8ftbKXgX5
	 XXPWZKDVt6NVxOG1o+LsFFYrDhboSIdBRg3RrDKoUe7YQd02EcfzTnjAW15POVuuakplU
	 II0H4FHdLsocI1l4tlJm7zCou0bdy8SJP97vNCskf7g9mfqNNrcF0NYACbbxYfeRvzBIb
	 mFbbvkLTkLN03XNxHI3D8Cz9vTjn6BKOC35wjK/0Qv4XsfdFWV1IcP+qTvfvw4lXrCQdV
	 Fd//vQ9jQyyEVaRLzFC2RgV+mgDMuvbmPAW5xy0mXe81BVcMI7L/o0BUznLEEKORhyA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383887;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=DUMdg0FCKkWoSuZChrkjgCQwgOsiGP7uHR7JHFvaD10=;
	b=GInxJTZILKhdut4XqaDKRgCLzdCdrJdRDF8IusL/RjaHmrVjX5F2IvxzOfdDmru8N+L+
	 cqkG168ZuqpElsq3eU2K8mKJH8ey7PbvgjspH1ZcIqKfj0EFFTtKPHhy7MXmgK/0JwB8f
	 jn11W/mY4Vr1PPDaJ50/nXS+J0InYkYW31KgnEQSscuoRjBJA/pzRcAEJpyOLn05ObXxS
	 98yWI9KrxQvKPjCCBrhXzxVzGrnFYsm7xA9DRHgHk8XaGRvLz7kVq9QdRg8KGEoreDqGJ
	 ng52EnNpCgD2X8OeDS8cAFaW6aqzvGrJzadzHtg3sTAiefLZtJNz2rmNeI/hYPtdciw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Hw3jd81N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d7dCFk3+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 14B38F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 14B38F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Hw3jd81N;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d7dCFk3+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BJ0Tt2325497
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI
	1TSqptx8=; b=Hw3jd81NmHg/0+GZZCaAh3X3F22B4NUDHeaHNNyVODQaa2hS55/
	Y1xW1OjX//o6dgGqrbkRsc47ma/ERJNFidFBuJb8n8flfF9j5iMXQNxTEUtVt+r/
	swsq+geq6clMDCNp2M3kuylrbWxsnGopKCqZPLhPZUNr5wxtq0OTpzrofNo6CHk3
	QZTgzHdcJ5meTQdj2Y6PZ5gL3ZPm3s49Ol38W+bId2ljclLtYisKG0C0j5YQNTo2
	qTEb3SCpjKSbIUAI0y3PwgFNYelHECUNilnS4eleahrKNdJ/EIlB2Egyt+dnOUd7
	ot9KKSo5/siSmNSHEXvllq3O0uBuf8qDC8w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh42d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9495c71055bso166984185a.2
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383883; x=1796988683;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI1TSqptx8=;
        b=d7dCFk3+3cZsER8lODMkGP6CmE7SZRAKa/bpT8AgifO1jZKFTPTy95ozwyui9J6RPw
         DISco98we1SScrAHFGxGAT9XFnFgtONL3gTnl6nwKxdEuePshdSVydzptBJqoWNikj9O
         s12ktHlvQxd00JWrpFA+6v/15QFsJ1fu05Cvrj6g9k/98BTkYmW6wUV3ngIIz9MJ384S
         8XKfoXgXVhSDpcMUweimTxfxsK7p2NbJuJuAaON5icmvw1Df3l4xM5Bj2pbQv+NPUKI7
         XKK28uyYKJ3JseF2+q8NH0nMoovp43zXmWuxbpciJM9gPis0LohWOVEZxfHEJj0EP/IP
         DErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383883; x=1796988683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI1TSqptx8=;
        b=S/+uALmJuP5u/1Y0p/zRc0tTlc451NcLcPWIn99aWz9mpMpWhvo66hiTyZ3kk93+/V
         P1q2FneEAnQFr2F0ypVBm/82oC85Cjl3HWrmDMfNfndZ0mS/fs5rHsojZbpXYhIh+mVo
         xv5kGby5lPZHTnBoJcKlqhJ3sxVhjPeN3IQO/tSUvRwvDnJQ0vmqU7lVNEAHRXo8t8P3
         SqP19+gSTlCansdKU8R11ES2jRn9YHmisxMB8p+IDvVT9yjuG/qaFcGGWUeQXE1kw49D
         s4d/TM26fI5TsBxjx38WbS33pswU2qleTeARJGOUw0WoEJy97zyhO3gCdKiDQ+t9vOCp
         inVA==
X-Forwarded-Encrypted: i=1;
 AL+hErEfha6gYSYinr8Vty2xogrAcilem3bmxzqKZBHnMcOxhsZXH5rqZKal+xgayaVtLeTpvh4CU8NSivdh@alsa-project.org
X-Gm-Message-State: APuU4Z8DsrJ1OrcUvDAUKk4VEAblQIryGPZ1cWbzmw/HduRhsS/JBBxg
	F9aLMNri2CnfgTRDYT/Pe9s+MKcQttuqXi3E9s1o8py2XcOHuYQ/zQbkYtAbaN7xOo3w/qXDw63
	Yy6pgfqUp8uRr9OFwSU0JOOMDKclMHXUtCbsjmttbq+0Mdrl10JiSwTA1wryLfHc83Q==
X-Gm-Gg: AZFdTZdqgJnf4ShVqP92rJm1PU7UKCJ1v7FzIdUjz5sFtj2ncvmN4qb3rfGSwI6aoC9
	l3h2NdxJk1RH5Z/4hX7FweyF+O4uzQjIPIuNcRhfn8p1rjbxDWbFBAWxQe2mNwQLyGEFsibRvJq
	jB6kwa8bPmlyaWzeBcDkTxUnkMpHp9hvh/0tVOPp6rYshhJFD784v1xPMHZBkcpRPveiP+HleZs
	jE6Zt4Vji1NjoGZ32Wr2pIYsNSmXT0lx/a0KRIHJkzXJkw/OoP4/tze2rqNw3titHMmMxM37Q+x
	d0Pnkv67r8aSxJMN7wKeWs5bp8T0lmTlrBwi+/Wi2r/Pkw+1dV2Ya2FwzC4NpR/kl3Hl3EQq9A6
	SKzTZOK8MkQzhJBfmJUCIn6UFnUda7XZvf7beu5xROEnZC1AvVLJ4xgliJMcaeS4l
X-Received: by 2002:a05:620a:7118:b0:949:e399:dc04 with SMTP id
 af79cd13be357-94a8279ba32mr239064285a.27.1796383882863;
        Fri, 04 Dec 2026 03:31:22 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:949:e399:dc04 with SMTP id
 af79cd13be357-94a8279ba32mr239059585a.27.1796383882321;
        Fri, 04 Dec 2026 03:31:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:19 -0800 (PST)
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
Subject: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection for
 WSA88xx
Date: Fri,  4 Dec 2026 11:30:36 +0000
Message-ID: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: V6lP-NB6uelvjUMwGRaahYQY9d-0fCDg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5oWJNhc9LSWR
 lwwJ2dgw7G7QcuKMtZOsP50vPrDbv8AoFNKszzGPj/8gZ+GAwESuXdlfIjDHZnRFY5gBgMfwqql
 T/dPMeQ0rZy/7ycYs6azeRrLspaTAU8=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a48b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8
 a=Q_n7VBErV7IiwWCwvmIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/Vfn6T/ej8cN
 kF8NbQiwWb/6Hps1dA60m07oDDDfkk+TF7/V0Hxe20tFXYOhoGgYChRQ5YNEZ6a3Ro0wLOXRVJc
 GtJMjG0EjJv+3DiMB+igLN3rL/Zj1EmNp9n1kpaoVltMwF2pLOW5Q1/NBC37J+6wwnkXFmvCwkC
 yxNluXADALlUMIBF6QXCsRrBxogc1rhzIvW0TADSjJfLi9qKWHl467KF3Er8JSdd75B4jsPrJEe
 ZQsTS/SGvMNY6X2tOTzAZrsLGJh5J11wD2Y3/5EP4som3cTpq55HrUPUx3/9jtLVb7zssdB/Nyc
 WhdOrzSUFqJ49ytOxALmjriaB146Bdp1vqb05Upny7qN2L6+wXSSk2qux2qaNlqS3zxH7XBvd7b
 kdz51JkPRyEPraHPiwxbUeDGv7YSaP7tW3n8ZbB6GCTyo3HWFR1+6Mh4ewIvgKIo0H68pCSYk32
 73Q+joX2niCXPHQMJIQ==
X-Proofpoint-GUID: V6lP-NB6uelvjUMwGRaahYQY9d-0fCDg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: N2JM5UPA25XYF2YJS3WB43KUJUI4EICW
X-Message-ID-Hash: N2JM5UPA25XYF2YJS3WB43KUJUI4EICW
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/N2JM5UPA25XYF2YJS3WB43KUJUI4EICW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the core
run .hw_params/.hw_free and stream events for codec DAIs of the other
direction. The V/I data never reaches userspace: the capture codec DAIs
power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

Changes in v5 (addresses sashiko-bot feedback on v4):
 - rebased on sound for-next
 - patch 06: wsa884x_vi_hw_params always calls sdw_stream_add_slave,
   with num_ports=0 when VISENSE is not enabled, so the master always
   gets a VI slave entry for the stream.
 - patch 08: suppress the duplicate hwmon device from
   thermal_tripless_zone_device_register() with a no_hwmon
   thermal_zone_params, and gate wsa884x_get_temp() on hw_init under
   sp_lock (dropping the redundant check in wsa884x_tz_get_temp).
 - patch 13: tighten sp_operation_mode + watchdog ordering: watchdog
   also disarms the VI result, finish cancels the delayed work before
   writing the mode, and an exported audioreach_sp_shutdown() lets
   q6apm's module unload path release the watchdog work.
 - patch 14: snapshot sp_vi_r0t0_cfg into a local before
   q6apm_send_cmd_sync() so the mutex is dropped across the DSP call;
   pass sp_operation_mode through as an argument from the caller.
 - patch 18: audioreach_get_sp_vi_t0() returns -EAGAIN if any registered
   zone is unreadable, and the event handler only caches R0/T0 when the
   whole run succeeded, so a cold-boot zone failure cannot land a bogus
   T0.
 - patch 19: event handler guards against zero-length payloads and
   zeros last_state alongside r0_cali_q24 on first event; abort finishes
   calibration first before taking the mutex, and the duplicate finish
   call is removed.
 - patch 21: x1e80100_snd_init() registers the speaker thermal zones
   only after qcom_snd_wcd_jack_setup() succeeds.

Changes in v4:
 - patch 10: VI calibration event now scans every speaker, caches R0
   per channel and records the terminal states so patches 13/18/19 can
   expose status/R0T0 cleanly.
 - patches 13, 18, 19: new controls and triggers for calibration state,
   live T0 readback and arming a run.
 - DT patches 22-24: carry Reviewed-by from Abel Vesa.
 - Rebased onto next-20261201.

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps" rework
   with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to 18, per
   Morimoto-san's suggestion that the cap is just a placeholder and
   should be grown when needed. 18 is the exact width needed by the
   glymur-crd WSA Playback link.
 - patch 02: expand commit message to explain that V/I feedback never
   reaches userspace; the capture codec DAIs power up their SoundWire
   ports and feed the DSP via a codec-to-codec control link, and the
   per-direction SoundWire stream runtime is added by the next qcom sdw
   patch (addressing Pierre-Louis' review).
 - patch 08: drop const from wsa884x_tz_ops to match the
   thermal_tripless_zone_device_register() signature on configs where
   it is not const (kernel test robot).
 - patch 18: use div_s64() for the Q6 temperature conversion so the
   module builds on 32-bit arches without __divdi3 (kernel test robot).
 - DT patches 22-24: pick up Abel Vesa's Reviewed-by.
 - Rebased onto next-20261130; no other code changes.

Tool use: an LLM coding assistant (Claude Code with Claude Opus) was
used for some of the patches in this series, to debug the bring-up and
to draft the code and commit messages.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur


Ravi Hothi (11):
  ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
  ASoC: codecs: wsa884x: add VI sense capture DAI
  ASoC: codecs: wsa883x: add VI sense capture DAI
  ASoC: qcom: audioreach: run VI module in calibration mode with
    per-speaker events
  ASoC: qcom: q6apm-dai: add S32_LE format support
  ASoC: qcom: audioreach: cache VI calibration results per speaker
  ASoC: qcom: audioreach: add speaker protection calibration trigger
    infrastructure
  ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal
    mode
  ASoC: qcom: audioreach: send static cfg blobs to speaker protection
    modules
  ASoC: qcom: audioreach: add speaker protection mixer controls
  arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

Srinivas Kandagatla (13):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
  ASoC: codecs: wsa884x: register the die temperature as a thermal zone
  ASoC: qcom: audioreach: add control link support to graphs
  ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
  ASoC: qcom: audioreach: add live speaker temperature (T0) readback
  ASoC: qcom: audioreach: add speaker protection calibration state
    control
  ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE
    link
  ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker
    protection
  arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
  arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI
    feedback

 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 ++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  10 +-
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   8 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  77 +-
 sound/soc/codecs/wsa884x.c                    | 165 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 819 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 106 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  42 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 313 +++++++
 sound/soc/qcom/sdw.c                          | 237 +++--
 sound/soc/qcom/x1e80100.c                     | 112 ++-
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  32 +
 sound/soc/soc-pcm.c                           | 139 ++-
 23 files changed, 2163 insertions(+), 143 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 92c8b08bb15f44e23aa616700a380293a3eb0c35
-- 
2.53.0

