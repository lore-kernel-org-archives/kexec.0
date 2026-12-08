Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EBA606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9uYpkRb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrXVrgXi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2nuw5QAADi2ZG6AwqcvdwQzVC4WvwLnZPZ1/XO/CeTw=; b=Q9uYpkRbLf6jLy
	lHC42K83FBuDxF2Wpi45tXd0xx0tsGFgxQ1rV5L+DQgDWYSZfoK7y4vJQuSf9R5OFK/JW5umUuv98
	2rWnr3Mr2RSrf5GNvL2D5/ZRjhcbo1J/e5Nlfe1/Ipwi9x917jZC89gA7BKZEyXE/dl+LWHgwocrt
	VbJxo4HZrqyEjGFRxRbXNZjRQ2x+ky+s8Kp472GDx8wl43AGQEzOdurebcfcE1kXmti0x7MBICQgx
	BIeY4BZHlUBSgn2IeQfhAQf1mC9GLwZ0+hp4EgU6/hBPO807IpScMpeqkkXefphFUgR7c+W1VC3bq
	Y3FRrmdEAAs45NpWi3SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaolk-00000008IQ9-1cZG;
	Tue, 08 Dec 2026 06:33:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaolk-00000008IPo-0Oaf
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:33:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2EA6561E50;
	Tue,  8 Dec 2026 06:33:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C991F0092B;
	Tue,  8 Dec 2026 06:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711622;
	bh=2nuw5QAADi2ZG6AwqcvdwQzVC4WvwLnZPZ1/XO/CeTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SrXVrgXiZJBBxhTS4ZfTVhTsbuaPS8TrejwmgrggtxTScEgI6hecv1/mD2Jq10zY3
	 qp9f4omT887surQ78XH6vVHHlVeyXjqTkMMQ1twm/qfQTA/Enpl1OF/e5V5mz2D+vA
	 ZQkJ4a32+A+vK8+FZrVVBwsV4+kbMdfT/GaYrnHbBnoO8OEMOjWtoKEgk8s9+qwJiT
	 6enbnOTzRE4Grbv406nVgGrMtq/+qJd6PGbqDAiRLqBDn7HgoRwg8YbRqJV+dL2pbG
	 thbebNsBJib56kaa82g938VqDLEuj9sn+zYp9AqRPWTz1YgmGbqgZN+sZJapoksGzv
	 1873GsFS2qEZA==
Message-ID: <sashiko-outbox-255871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] liveupdate: Check the ioctl number before reading
 the user size
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Pasha
 Tatashin" <tatashin@kernel.org>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:33:39 +0000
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796710977.gi=
t.chris@chrisdown.name

