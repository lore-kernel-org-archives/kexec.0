Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBA6606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+Ze4KYK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp7/+v3H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sit2Z3MWsYU4CEno5Vh/pIeSegYpCnLSH4C+MoAoL3o=; b=j+Ze4KYKOAr3pHGmD6C8B8og4D
	nXaKFqYmoYAWM55PA82CZ9Q9Nz4AFmakpHNnjC5FwvfrfWWqJxzpj1vJ+npjsJaSyjAkWVUvzvJVi
	M1a1Is0lOnHicFro5F+QH/Lf5NUdvhRED3KU5y7EivFfcl1O0/A8dy9ADpzLMGHjB9TSJUjcHxKwG
	JCPXvLyloBVqdhEgvMoofTlIhPIWad+Mrvoj67CemwjORK7B0/NeELWE7vHNN5/TUwyZrqTbXL720
	5FC4wr2NsbwGVp2kjtc4SzFz/OscJxzLX1UJNg/F4IYhSUT2QU26z6uPUbEyrOqZP+jtYbAnJQvCw
	gM1sZwZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYYv-00000009pWS-0umz;
	Wed, 02 Dec 2026 00:51:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYYn-00000009pW1-3qH5
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:51:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A615400D6;
	Wed,  2 Dec 2026 00:51:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BF681F000C1;
	Wed,  2 Dec 2026 00:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172661;
	bh=sit2Z3MWsYU4CEno5Vh/pIeSegYpCnLSH4C+MoAoL3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tp7/+v3H8nrg28uUb/zuWA2c96euiI2UcIRvauOeFCme0PlUfT94Zj1cv8EuB/FsW
	 YOPCLat4FiscNvSX+YipI4cXToI3CypW12KDNgIk5J81dWOXT5AfhJrTiVB9m3iHnL
	 DVKmjLP4WykS6lBVj/H6l2Q2L5IzdqSfzYJHqj+vniTsCmzh7kNZTothIfgTe6cxdu
	 Q4wWwBb+WS094Xtn1AsdK0/CiUniB5VmF6LCBV9WU0i+ZRFQvGHttUF9PYyKrlw54s
	 R3PSa/AYgJx9xw/jJDf8N4Yjvrcau2kRAyD1eBK6VYC4WkijNsVj9W0nQd+zAQ9EUj
	 WQU+3EDHaY3ug==
Message-ID: <sashiko-outbox-244546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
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
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:50:59 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has finished reviewing this 18-patch series:

- Patches 3-18: no issues found.
- Patch 1 ("liveupdate: Export symbols needed by modules"): 1 related
  pre-existing bug noted
- Patch 2 ("selftests/liveupdate: Exit with KSFT_SKIP when vmtes..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202003955.3607=
156-1-dmatlack@google.com

