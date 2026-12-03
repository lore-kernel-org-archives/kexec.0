Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410D1606A690
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 11:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XDZit6PS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLyTU5Eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P5p8TWlOx2pRRDZxitUKkfML4JTRj3JllQFnMG4X2qk=; b=XDZit6PSybcEJM07gLlJi1GGmN
	pv3fO37RsfHCm7Q3P+4ir7xYhpUBtMvdzPocvG7iw+Pc7Ya9FCS3J6HcrzE/+LsDWGfM9FeIXBOnm
	2jMRYYtEClbMHh1yJV//wRUPt3zSvDCRLxhm6rXjI68e0ioFlF9KpkpMQSx3GDZ0+nS/Oc18QQNgR
	r4KSu8YEY3bZdKsUMklir8WXSYmJql0yjI6MUWISr9d/Dcdhq9LyMlwDT3MMtt7IjUTJyNKC3fDF0
	cQvVlMajmz3afi1On2j5TQ3T6uZN98koTGHh9F8nFU13qmD+blRgENwFKkxHFXx5gEIlhtWL9wZPp
	msrbLjoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4mE-0000000EMEw-3dEV;
	Thu, 03 Dec 2026 11:15:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4mD-0000000EMDW-0Gpj
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 11:15:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 237FE416B5;
	Thu,  3 Dec 2026 11:15:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C421F00893;
	Thu,  3 Dec 2026 11:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296500;
	bh=P5p8TWlOx2pRRDZxitUKkfML4JTRj3JllQFnMG4X2qk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oLyTU5Eo7tgUjc2FuAAoae6KfD/aKk29YlxMZctqOAlA6Kp1Bv7dHN7aIsHX83GZS
	 0G/SxxaCk/WwOW1IsTF6j5V0vAhC5l4mb3ZYbEyx/TWGL7lLfu3n2uU0Qnt0YyjbaL
	 UmSxrM7uVQ6ynIhHFsasX3m6l9lcMOKcy739NZ3Tht6tyHT8tHosMfGh4bs4z37L6Z
	 iWex6MPIyIOvrDrM7fnRKRFEU1XFz6A/dGZllPV6bCL0Be/AXBla4TO5WnATEdaulg
	 76Ysmi3zn6e0icXa8ZwdD32yC9nOXfi+lcxNgcPzJtMDpJ4Y+LO51EMkgpLeHzc967
	 yJp8K7UPBWJdg==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,  Mike Rapoport
 <rppt@kernel.org>,  Pratyush Yadav <pratyush@kernel.org>,  Shuah Khan
 <shuah@kernel.org>,  Shuah Khan <skhan@linuxfoundation.org>,
  linux-kselftest@vger.kernel.org,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org,  linux-api@vger.kernel.org,
  sashiko-bot@kernel.org,  kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: Test ENOTTY for unknown
 ioctl numbers
In-Reply-To: <af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
	(Chris Down's message of "Wed, 02 Dec 2026 14:44:42 -0800")
References: <cover.1796251200.git.chris@chrisdown.name>
	<af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
Date: Thu, 03 Dec 2026 11:14:55 +0000
Message-ID: <2vxzv75aty34.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02 2026, Chris Down wrote:

> Check that command numbers outside the ioctl tables of /dev/liveupdate
> and of a session fd fail with ENOTTY, not EINVAL.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Pratyush Yadav <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav

