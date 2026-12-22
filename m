Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C231606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 14:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p00HKomi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+JV/Jmo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=; b=p00HKomiPIiy7EQ5na+iupE57C
	XJVRmX7pIhFqSq6G2G/socegBSCGrtyOugR/pAfEN+pBvQqk+SrMXCBKYYpXf8WzU9K4vjhx8uvSH
	8uTEL0GEuPdY351blBWGwDTg9ndl/MumUOVUhoKgw/LNZdOemqqkEiLvvxMRJGmypprJgCvZp5dT7
	3cfWBQspKUzG7cGwL+fN51S80TizVWOtcLjZIBlVf1Q3oLS8AV8tVAblWkh5UywYXdzyuBZgNKFJq
	PkgsbqCuZtm6ceGXrk7UtmvZBvrhBggnyqIMpBAdY4X1uDYfeJbJ1mi7ENSp5/qvKjDTyvNZuby7j
	2OIMTDaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0y8-0000000Arqc-3pbx;
	Tue, 22 Dec 2026 14:36:00 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0y4-0000000Arq9-0ytt
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 14:35:57 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-681ea3db2b7so772062d50.3
        for <kexec@lists.infradead.org>; Tue, 22 Dec 2026 06:35:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950155; cv=none;
        d=google.com; s=arc-20260327;
        b=c36WMZqW5UrgGEFRSnEYaLm6nik+Sb+Dc7y/It93L7eqVg33UTIxqs7B3t7xzrGBuL
         /e96nqntqKQvwGYEQUPNTvBqUMmcKi5/KNttqr0isSCvh6moXVtoMl2vJ5Ubje9/3nhN
         5zxy1wCccxZF/AHE/yquEMBJekkbKkgkziEl+p0bGbnOer3UT8bAN9vp64EVJMvEXsVV
         J6qIP3gU/mrXmTXJK84cTSWOlBPSvlA4fQTzgqhfgmL+RiWvTuUQDyD17Is4uanpPWhu
         wq0P+VdXxtcM/NIgColt//zhMcvTeHIkq0jxediDMGWtEDsQ9crDW8REFbEyk8kkLC/v
         GdBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
        fh=XVAZ5t5lLEnfGGRCBsiImxnsMyyWvKuZ3CrrTzR+oek=;
        b=PA13vIBNi6XurQxtwTvDGNG/vps92y1nAYTg+CzM6ULkz/kLQnTnl4DpBwfASNLd7G
         MP5N+A6wM6anHgNYtKm17pUz5sTMXglz1TXnVMgwUb5tc8s7Mum7H9GKsD3rWTEoZ7aX
         6fF2URU0KoZN/uQdh/hxXmKKKaQJWfq5+BxGIOCRWRtaz8XXIH8mK/9xv2A4Twnyeia/
         7Xm8mXfCWIjfMbh/Rza5qsNbVGlTjrXz/xADrzFZhRuFqi46R1Mzd2L+/2SQ4msvmJiC
         VD1xYpYRqe61aYb/mNGVL7+uLnbbbGl+t6K7XvwSi+qkrJzGbf9h7Un9Ho8dec2eYUrC
         sylA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950155; x=1798554955; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
        b=G+JV/Jmoye+6xmUQmkwX8HW/PtN+8VPLNngJxAiPq53fmNLkHGl8TjGdZeMvSJ/lJc
         g1O0zAIAgb4Qc7BML9PIo4093+6eH5ABggEKG8UNs1DTgidKQ7chQ7X92gthESc2I3G7
         uJuhNA/rSqUy1Bw48pjPxPUaZThddFNo2G3sVqrJnWAjGdKq+iGYQdjifApb9gzQpssO
         Nl/Od2njiIF09cyA9WT7rDBbjxrFbCspmEi+SJigm0eGb0dOizheZ9Ezglhw2pQlsG4I
         9iFplYILSiqkajbu6bmsLVJeqkPWknVpQFc45TkjiN5iSLhy3IGxWGCk1wsZ7NH/5LT1
         KK5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950155; x=1798554955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lKvCRHtRrufTj4pg2SJv62S7AnSLZFeHUh/2DApmOr4=;
        b=V1M2C/QFbRNxGx8R4riOXa9Xm6GPYMGkk28XXlWbiAhasQOWjSW4vyej7VRfqlr7U4
         4BAqMRBg6meuRWMbTT7j20fq/HYVuyBROafuOdqkLg2mkZFiefwuHjhTw7c1oth/5ovC
         Rfc2CxqzQCcmE9PUZDOOGiq7/M3XsoO3UQnzS35D5geoCF2lXF6S+K0ZaKYcpOtXHwXK
         s7IV+8n0FUqFt5+j51qxzjoEBvpU5WAquURIg3cXAhoG6yUyysGoAXmNA04fCeW5vX5j
         SSef/jZ+Rz1z/bk9T8hmmy/K/d78OVQAdzj9ZkCP98FpSxOCpnMUdEEM07b9R9NPgK9L
         3bHg==
X-Forwarded-Encrypted: i=1; AL+hErHaS0cROk8rdPVSkZXG2Ymv1pUlFiW1V1DdkK99/jk8K1VQQMQunk6nuVEWZc26cMB4vV/qlA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9GO+tLRskx2xFVLBtr6xECAMjt0uieaXfPPeUscjlJKE+aBTf
	wg9zQAW8xtAUK94JDkBvuGA/1E9A9/DtEtigVQZkDEueQya/xrs7XiAOyKVnJUUFvDn6vtfISVG
	DfnIKfdjLe4H5s90slTo4x1qTUcjvfwOvzRCs2vQ=
X-Gm-Gg: AZFdTZd1xsT2jRDr7I0sk21X2F/eDVSJpK+vDHTGVkadMUvO6OwGSvC0/CC+3MnVMXl
	ROpGKCM/ecjjIOCVlD537bF5kyUDLhtiX+Scx2hZ5lKSs4k+LdAQfSs82i/f8JG1uxzuL962236
	H6D99gWKrHRN6q75sNncJGcXY8ipu37sJahhAMrJEarroGil8mJZkLdZ5WbbDRYvhQPN83nsjS7
	+UvRvau9jLonTDFQeYcuiYxTN+WYcUFe7/hyR3VYKxaqEPQnwTZUXwODVTwGRPGdDTm+OhhlIFF
	rNtaBpPBl+QWfGKfJPvDtVr6mP/OPN+p4rbN92sUmR47yLrWmgNErdyrQEIjgcRrcTp9n3kxY35
	ZtqtAQ22BBR5F3dj8x7Fw4WjatVs0QgK5XpHf26X13r+jOqyikF2++xtkMp+FvFYSzCDm/2Osgc
	RLbw==
X-Received: by 2002:a05:690e:d43:b0:680:95af:5315 with SMTP id
 956f58d0204a3-6820e9a5314mr528575d50.1.1797950154706; Tue, 22 Dec 2026
 06:35:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220125633.6117-1-davemadmaxxx@gmail.com> <179786785070.2732184.17591369342771788082.b4-review@b4>
In-Reply-To: <179786785070.2732184.17591369342771788082.b4-review@b4>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 11:37:02 -0300
X-Gm-Features: Aa3M54qG8CeyHE_re4-vUqg49bNsrSenUFNflEvWWLuArhROgRh2-yh_7_yRO-g
Message-ID: <CADy8qZh8yV47zE0RY5NMET_nBdNcc15E5bn2Y3Z5PQPGVSjBeA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on error
To: rppt@kernel.org
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, 
	coiby.xu@gmail.com, akpm@linux-foundation.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_063556_288360_E79CABF1 
X-CRM114-Status: GOOD (  39.53  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thank you for the explanation and for taking the time to review the patch.

I'm relatively new to contributing to the Linux kernel, and since this
code handles sensitive cryptographic key material, I'd prefer to leave
the implementation of the final fix to someone more familiar with this
subsystem.

I'd be happy with a Reported-by tag:

Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Thanks again for your feedback and for helping me better understand
the subsystem.

Best regards,
David


On Mon, 21 Dec 2026 17:44:10 +0200, Mike Rapoport <rppt@kernel.org> wrote:
> Hi,
>
> > In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
> > (which points to the global keys_header) is freed, but keys_header is
> > not reset to NULL. This leaves a dangling pointer that can trigger a
> > double-free on a subsequent build_keys_header() call.
> >
> > If is_dm_key_reused was enabled when kexec_add_buffer() fails, resetting
> > keys_header to NULL without also clearing is_dm_key_reused would cause
> > the next kexec_file_load() to skip build_keys_header() and pass a NULL
> > kbuf.buffer to kexec_add_buffer().
> >
> > Additionally, in build_keys_header(), returning early when a key lacks a
> > description or when read_key_from_user_keyring() fails leaks the newly
> > allocated, partially populated keys_header.
> >
> > Use kfree_sensitive() to wipe plaintext dm-crypt key material before
> > freeing keys_header, clear keys_header to NULL on both error paths, and
> > reset is_dm_key_reused to false when kexec_add_buffer() fails.
> >
> > Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > ---
> > Changes in v2:
> > - Reset is_dm_key_reused to false when clearing keys_header on
> > kexec_add_buffer() failure to avoid passing a NULL buffer on the next
> > kexec_file_load() (Sashiko AI review).
> > - Use kfree_sensitive() instead of kvfree() to clear plaintext dm-crypt
> > key material on the error paths (Sashiko AI review).
> > - Clarify commit message regarding kexec_crash_image and the reuse path
> > (Sashiko AI review).
> >
> > Found by static analysis; compile-tested only.
> >
> > kernel/crash_dump_dm_crypt.c | 14 +++++++++++---
> > 1 file changed, 11 insertions(+), 3 deletions(-)
> >
> > diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
> > index c685497cd470e..bc40fa69bd885 100644
> > --- a/kernel/crash_dump_dm_crypt.c
> > +++ b/kernel/crash_dump_dm_crypt.c
> > @@ -388,7 +388,8 @@ static int build_keys_header(void)
> >
> > if (!key->description) {
> > pr_warn("No key description for key %s\n", item->ci_name);
> > - return -EINVAL;
> > + r = -EINVAL;
> > + goto err_free;
> > }
> >
> > strscpy(keys_header->keys[i].key_desc, key->description,
> > @@ -397,13 +398,18 @@ static int build_keys_header(void)
> > if (r != 0) {
> > kexec_dprintk("Failed to read key %s\n",
> > keys_header->keys[i].key_desc);
> > - return r;
> > + goto err_free;
> > }
> > i++;
> > kexec_dprintk("Found key: %s\n", item->ci_name);
> > }
> >
> > return 0;
> > +
> > +err_free:
> > + kfree_sensitive(keys_header);
> > + keys_header = NULL;
> > + return r;
>
> This does not fix a leak. keys_header is a global that is not lost on
> return. The next build_keys_header() call frees it, and with reuse
> disabled the partially filled header is never used. Freeing it here is
> only hygiene, because it removes the plaintext keys that were already
> copied. The commit message should not call it a leak fix, and this
> hunk does not belong in a stable fix.
>
> > }
> >
> > int crash_load_dm_crypt_keys(struct kimage *image)
> > @@ -441,7 +447,9 @@ int crash_load_dm_crypt_keys(struct kimage *image)
> > r = kexec_add_buffer(&kbuf);
> > if (r) {
> > pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
> > - kvfree((void *)kbuf.buffer);
> > + kfree_sensitive(keys_header);
> > + keys_header = NULL;
> > + is_dm_key_reused = false;
>
> This replaces the use-after-free with silently dropping the reused keys.
> reuse is used to reload the crash kernel after CPU or memory hotplug
> without reading the keys from the user keyring again.
> kexec_file_load() has already freed the old kexec_crash_image at this
> point, so after a failure any further write to reuse fails with -EINVAL.
> The keys copied from reserved memory are lost, and the next load falls
> back to build_keys_header(). That fails unless the logon keys are still
> in the keyring.
>
> If you leave keys_header alone here, retrying the load with reuse still
> set works with the keys already in memory, and without reuse the next
> build_keys_header() frees it as it does today.
>
> Also, if you want to wipe the key material, the place to do that is the
> kvfree() at the top of build_keys_header(), which runs on every reload.
> Changing only the error paths is inconsistent.
>
> --
> Sincerely yours,
> Mike.

