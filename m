Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A55606A31D
	for <alsa-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vVGZxgE8
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6C4AC601F2;
	Mon, 14 Dec 2026 05:21:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6C4AC601F2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797222123;
	bh=0bdSU/bnK+f+Dz8VW+T/L43oovYALLXfLBjDoKCNtLA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=vVGZxgE8nFI9/tjgdJlMfCgnbE/h2uuO042yLn/qaqHykVEB65COkSoJxsLLQ1vi3
	 8+2VM9uDNZ0V+oJ8sH7d51IXumEfkE1GuTloyeKJ60i0fi/QKMYb+d5zORLZx4r6Wq
	 Z7063QIQmcrTU2vAFHHV2t8Tq+DohAVep9b2QD2I=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 34604F806BF; Mon, 14 Dec 2026 05:21:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 67933F806C0;
	Mon, 14 Dec 2026 05:21:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 50BA2F80580; Mon, 14 Dec 2026 05:21:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797222079;
	b=r2Ya/C2P3+AzDPAmKfar/i66hn9t7wD9BjaXv/Ve/abf121xzN4G+xlU5lY6DfGFHQCV
	 CBGV+U6YBC7+IFkwEjX4zvpwUeGJWpqe892Ha1P/5f2c+8HQ2u1t707VsK/7/naziy6t7
	 QB4rFS/GiII1hbJ2ydfsEWGc+Yaf2KAiY+kc83/LztRqNcgmDGjIlsMi3KoM9MEldv9vi
	 ETCV8kCHqCePSrTEI1ft43/03Ahl6hBqOjROv2h3UGniYYki1kRekxHf4jWYFaJGVrbbl
	 KOsuFBVBJIKNYpmh9MHvKeh2AxSK4LgTTTjQzvT/0NpllFWUJ9FscyxndbooExgzNMQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797222079;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=0bdSU/bnK+f+Dz8VW+T/L43oovYALLXfLBjDoKCNtLA=;
	b=oFFBAuioetY6kXg0K93lzucA6KK7BNlNKZ/T+GB3W5IMIin1lwDYZikCvyjvnucnYzA6
	 In6MgHEEWYXGDNDpeMyT4GkkFuctqMu13kIiP9Pcxlu6+4bLXtetm4xYrYweo5QbAGs9B
	 Cd2Lifa1ciEvYdUj5n6EK5h9J12FZyz0nXa+WNSKx7pnZJWYW5zTkcWouyYylXJQ7Tm71
	 TPYv7a3ppSCymuqLyQJeVb3ZXjU3XtUG4SiVBn0LvDvIdkYYV8YyHS5ss7zY1O38yvWKd
	 TonEDe168lSjWo/Up73d4FpZVTvHaFwXkQvtBG1ElZB7nGbzHrdOOp3QIk9tdJEAEHQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 45227F80185
	for <alsa-devel@alsa-project.org>; Mon, 14 Dec 2026 05:21:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 45227F80185
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f103f52a268800-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/956@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/956@alsa-project.org>
Subject: ucm2: USB-Audio: add Focusrite Clarett+ 8Pre split configuration
Date: Mon, 14 Dec 2026 05:21:23 +0100 (CET)
Message-ID-Hash: H2YC54FR5RH5RCBUPHPVNUEHACBSILZ7
X-Message-ID-Hash: H2YC54FR5RH5RCBUPHPVNUEHACBSILZ7
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/H2YC54FR5RH5RCBUPHPVNUEHACBSILZ7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NTYgd2FzIG9wZW5lZCBm
cm9tIGp1bGllbm1hcnk6CgpBZGQgVUNNMiBzdXBwb3J0IGZvciB0aGUgRm9jdXNyaXRlIENsYXJl
dHQrIDhQcmUgKGAxMjM1OjgyMGNgKS4KCkF0IDQ0LjEvNDhrSHogdGhlIGRldmljZSBleHBvc2Vz
IDIwIHBsYXliYWNrIGFuZCAxOCBjYXB0dXJlIGNoYW5uZWxzLCBgUzMyX0xFYCBvbmx5LiBUaGUg
SGlGaSB1c2UgY2FzZSBleHBvc2VzOgoKLSBgTGluZSBPdXRwdXQgMSsyYCwgYDMrNGAsIGA1KzZg
Ci0gYExpbmUgT3V0cHV0IDcrOCAvIEhlYWRwaG9uZXMgMWAgYW5kIGBMaW5lIE91dHB1dCA5KzEw
IC8gSGVhZHBob25lcyAyYAotIGBJbnB1dCAxLTIgKE1pYy9MaW5lL0luc3QpYCwgYElucHV0IDMt
OCAoTWljL0xpbmUpYAotIFMvUERJRiBvdXRwdXQsIFMvUERJRiBpbnB1dHMgMSBhbmQgMgotIEFE
QVQgb3B0aWNhbCBvdXRwdXQgYW5kIGlucHV0ICg4IGNoYW5uZWxzIGVhY2gpCgpUaGUgRGlyZWN0
IHVzZSBjYXNlIGtlZXBzIHRoZSByYXcgMjAvMTgtY2hhbm5lbCBzdHJlYW0gZm9yIERBV3MsIHdp
dGggbm8gcmF0ZSBwaW5uZWQgc2luY2UgYm90aCA0NC4xIGFuZCA0OGtIeiBhcmUgdmFsaWQgYXQg
dGhpcyBjaGFubmVsIGNvdW50LgoKTm90ZXMgZm9yIHJldmlldzoKCi0gVGhlIGxheW91dCBmb2xs
b3dzIHRoZSBTY2FybGV0dCAxOGkyMCBjb25maWd1cmF0aW9uIGFuZCBhc3N1bWVzIHRoZSBkZXZp
Y2UncyBkZWZhdWx0IGRpcmVjdCByb3V0aW5nIChQQ00gbiA8LT4gcG9ydCBuKS4gVGhlIGNoYW5u
ZWwgbWFwIGlzIGRvY3VtZW50ZWQgYXQgdGhlIHRvcCBvZiBgQ2xhcmV0dC04UHJlLmNvbmZgLgot
IExpbmUgb3V0cHV0cyA3KzggYW5kIDkrMTAgYWxzbyBmZWVkIHRoZSB0d28gaGVhZHBob25lIHBv
cnRzLiBFYWNoIHBhaXIgaXMgZXhwb3NlZCBhcyBhIHNpbmdsZSBzdGVyZW8gZGV2aWNlIHJhdGhl
ciB0aGFuIGFzIHR3byBjb25mbGljdGluZyBkZXZpY2VzIChhcyB0aGUgMThpMjAgcHJvZmlsZSBk
b2VzIGZvciA3KzgpLCBiZWNhdXNlIGJvdGggbmFtZXMgY2FycnkgdGhlIHNhbWUgc3RlcmVvIHNp
Z25hbCBhbmQgYSBjb25mbGljdCB3b3VsZCBvbmx5IHNwbGl0IHRoZSBIaUZpIHZlcmIgaW50byBz
ZXZlcmFsIGVxdWl2YWxlbnQgcHJvZmlsZXMuCi0gYEZvcm1hdCBTMzJfTEVgIGlzIHNldCBleHBs
aWNpdGx5IG9uIGV2ZXJ5IGBTcGxpdFBDTWA6IHdpdGhvdXQgaXQsIGBjb21tb24vcGNtL3NwbGl0
LmNvbmZgIGZhbGxzIGJhY2sgdG8gYFMxNl9MRWAsIHdoaWNoIHRoaXMgZGV2aWNlIGRvZXMgbm90
IHN1cHBvcnQuCi0gT25seSB0aGUgQ2xhcmV0dCsgOFByZSAoYDgyMGNgKSBpcyBtYXRjaGVkLiBU
aGUgb2xkZXIgQ2xhcmV0dCBVU0IgOFByZSAoYDgyMDhgKSBpcyBwcm9iYWJseSBjb21wYXRpYmxl
IGJ1dCBJIGhhdmUgbm8gd2F5IHRvIHRlc3QgaXQuCi0gVGhlIHByb2ZpbGUgaXMgYmFzZWQgb24g
R2VvZmZyZXkgRC4gQmVubmV0dCdzIHVuZmluaXNoZWQgQ2xhcmV0dCA4UHJlIHByb2ZpbGUgZnJv
bSBoaXMgYWxzYS11Y20tY29uZiBmb3JrIChjb21taXQgYDc2NWM5NTJgKSwgY29tcGxldGVkIGFu
ZCBwb3J0ZWQgdG8gdGhlIGN1cnJlbnQgdXBzdHJlYW0gY29udmVudGlvbnMgKGBkaXJlY3RtLmNv
bmZgLCBgRGlyZWN0VXNlQ2FzZWAsIGBIaUZpIChkZWZhdWx0KWAsIGBTdHJpbmdNYXRjaGApLgoK
VGVzdGluZywgb24gRGViaWFuIDEzIHdpdGgga2VybmVsIGA2LjE3LjAtMTAyNi1vZW1gLCBQaXBl
V2lyZSAxLjQuMiwgV2lyZVBsdW1iZXIgMC41LjgsIGRldmljZSBmaXJtd2FyZSAoYmNkRGV2aWNl
KSBgMDdlMGA6CgotIFRoZSBpbnN0YWxsZWQgYWxzYS1saWIgKDEuMi4xNCkgY2Fubm90IHBhcnNl
IHRoZSBjdXJyZW50IFN5bnRheCA4IHRyZWUsIHNvIFBpcGVXaXJlIHdhcyB0ZXN0ZWQgd2l0aCBh
IGJhY2twb3J0IG9mIHRoaXMgcHJvZmlsZSB0byB0aGUgb2xkZXIgc3ludGF4IChzYW1lIGRldmlj
ZXMgYW5kIGNoYW5uZWwgbWFwcGluZzsgb25seSB0aGUgdHdvIGhlYWRwaG9uZSBsYWJlbHMgYW5k
IHRoZSBleHBsaWNpdCBmb3JtYXQgZGlmZmVyKS4gV2l0aCBpdCwgdGhlIEhpRmkgcHJvZmlsZSBj
cmVhdGVzIHRoZSAxOCBleHBlY3RlZCBub2RlcyBvbiB0aGUgcmlnaHQgY2hhbm5lbHMsIGFuZCB0
aGUgRGlyZWN0IHByb2ZpbGUgZXhwb3NlcyB0aGUgMjAvMTggY2hhbm5lbHMgdG8gSkFDSyBjbGll
bnRzIChjaGVja2VkIGluIEFyZG91cikuIE5vdGUgdGhhdCBQaXBlV2lyZSBvcGVucyBgaHc6YCBk
aXJlY3RseSBhbmQgc3BsaXRzIHRoZSBjaGFubmVscyBpdHNlbGYsIHNvIHRoaXMgZG9lcyBub3Qg
ZXhlcmNpc2UgdGhlIGFsc2EtbGliIHNwbGl0IFBDTXMuCi0gUGFyc2VkIHdpdGggYGFsc2F1Y20g
ZHVtcGAgYnVpbHQgYWdhaW5zdCBhbHNhLWxpYiBgNjM1ZWE1M2Agb24gdG9wIG9mIGFsc2EtdWNt
LWNvbmYgYDJkZGVkOTJgOiBIaUZpIHZlcmIgd2l0aCAxOCBkZXZpY2VzIHBsdXMgdGhlIERpcmVj
dCB2ZXJiLCB3aXRoIHRoZSBleHBlY3RlZCBjaGFubmVsIGluZGljZXMuIFdpdGhvdXQgdGhpcyBj
aGFuZ2UgdGhlIHNhbWUgYWxzYS1saWIgcmVwb3J0cyBgVUNNIGlzIG5vdCBzdXBwb3J0ZWQgZm9y
IHRoaXMgVVNCIGRldmljZWAuCi0gTm90IHRlc3RlZDogb3BlbmluZyB0aGUgYWxzYS1saWIgc3Bs
aXQgUENNcyBkaXJlY3RseSAobm9uLVBpcGVXaXJlIHNldHVwcykuCgpJIGNhbiBwcm92aWRlIHRo
ZSBgYWxzYS1pbmZvLnNoYCBvdXRwdXQgb24gcmVxdWVzdC4KCvCfpJYgR2VuZXJhdGVkIHdpdGgg
W0NsYXVkZSBDb2RlXShodHRwczovL2NsYXVkZS5jb20vY2xhdWRlLWNvZGUpCgpSZXF1ZXN0IFVS
TCAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mL3B1bGwv
OTU2ClBhdGNoIFVSTCAgICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2Et
dWNtLWNvbmYvcHVsbC85NTYucGF0Y2gKUmVwb3NpdG9yeSBVUkw6IGh0dHBzOi8vZ2l0aHViLmNv
bS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZgo=
