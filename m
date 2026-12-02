Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E6C606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0/CG1Jg1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STqibUfu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l/M3cEOSL+lFwxwXDBtorGxa9uFpJLMRZw1ns3tLnAk=; b=0/CG1Jg1doJxzKSgEXI+gJxwCE
	6QZYqa/49FYig+KRyNNGwArfEj1Rc4h/2bDhrhjMECAGsnFbof0C78xhgrokNlXRqdHrK/ZaNCCs7
	VPQhGRqf6lWnUoHwpJZI195FQYo6LGRbncP25ZXoDTn9gA5N750B2sb98EVCSjaEYHuXg8dOaU/kt
	HYziIQ442DhzdAcwonAHnTnjC/KZO58sx/J6FdyfiF6j5gHzeoN7wUnrP8auyc6j+Nc90I8Enix/c
	vGVhBdladNHSZ/DsPfB7UEbo3NJZXW9/ZabtEcadC6ugXM7lfsOY9LHGJdBskUyvo7uhn0RHfftFH
	el+QVyGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYSj-00000009oTo-0aei;
	Wed, 02 Dec 2026 00:44:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYSh-00000009oTh-1gWx
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:44:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5810A60F2C;
	Wed,  2 Dec 2026 00:44:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599441F000C1;
	Wed,  2 Dec 2026 00:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172282;
	bh=l/M3cEOSL+lFwxwXDBtorGxa9uFpJLMRZw1ns3tLnAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=STqibUful57wlOolHZC7sj4Hy7CNUW9A5+e3YJaUZEC7jDnqLWRyV6YFJ/fehJdyS
	 m/GWsBZ11IiCchsF+rKQhF/kmIy3FUzqgHT3Vt7uc7GhekEceWS05F2kgoxGSI+nDm
	 M1t5WK3goQzXVJ6HVEHNK2z/u1783F7AZYtOonimY9KvrwFglHzI0ex5f0/iRX9zxV
	 nRUe3nE03gqG2l95rRRlpgo4sGypvZYY7mZwTFOz0RB0ard4joukd999ToHAjCCatq
	 gQqajGdsRqdZu29GGHhPQ8sf9KLOBBI/G+7fLQDCHQvR7uwdJRDmL5l9wpMmWspAl0
	 c008/BlMkTyQg==
Message-ID: <sashiko-outbox-244523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
To: "David Matlack" <dmatlack@google.com>, kexec@lists.infradead.org, linux-pci@vger.kernel.org
Cc: "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>, "Jacob
 Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe" <jgg@nvidia.com>, "Josh
 Hilke" <jrhilke@google.com>, "Lukas Wunner" <lukas@wunner.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Parav
 Pandit" <parav@nvidia.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Paul
 Walmsley" <pjw@kernel.org>, "Pranjal Shrivastava" <praan@google.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Samiullah Khawaja" <skhawaja@google.com>, "Shuah
 Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>
In-Reply-To: <20261202003955.3607156-3-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-3-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:44:41 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: missing Fixes trailer for cleanup()
  KSFT_SKIP fix
--

commit 8b3910582f94959e85b9a8eb97ef2dfb6fa3b7a8
Author: David Matlack <dmatlack@google.com>

> selftests/liveupdate: Exit with KSFT_SKIP when vmtest.sh skips a test
>
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
>
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

[Severity: Low]
This fixes cleanup() overwriting the KSFT_SKIP exit status from skip().
Should this include:

  Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastru=
cture and scripts")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202003955.3607=
156-1-dmatlack@google.com?part=3D2

